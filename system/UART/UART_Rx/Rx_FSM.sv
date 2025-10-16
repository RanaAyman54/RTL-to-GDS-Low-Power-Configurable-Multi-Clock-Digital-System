module Rx_FSM #(
    parameter DATA_WIDTH = 8 
)(
    input CLK , RST,
    input RX_IN ,
    input PAR_EN,
    input Parity_Error,
    input Stop_Error,
    input strt_glitch,
    input [$clog2(DATA_WIDTH):0] bit_cnt,
    input [5:0] edge_cnt,
    input [5:0] Prescale, 
    output reg deser_en,
    output reg par_chk_en,
    output reg strt_chk_en,
    output reg stp_chk_en,
    output reg data_valid,
    output reg enable, //to enable edge counter
    output reg dat_samp_en
);

typedef enum bit [2:0] { 
    IDLE = 3'b000,
    START = 3'b001,
    DATA = 3'b011,
    PARITY = 3'b010,
    STOP = 3'b110
 } state_e;

 state_e cs ,ns;

 reg data_valid_c;


 ////////////////////////////state memory////////////////////////////
 always @(posedge CLK or negedge RST) begin
    if(!RST) begin
        cs <= IDLE;
    end
    else begin
        cs <= ns;
    end    
 end

 ///////////////////////////next state logic////////////////////////////
 always @(*) begin
    case (cs)
        IDLE : begin
            if (RX_IN)
                ns = IDLE;
            else
                ns = START;
            
        end
        START : begin
            if (strt_glitch)
                ns = IDLE;
            else if (edge_cnt == (Prescale - 1))
                ns = DATA;
            else 
                ns = START;     
        end
        DATA : begin
            if ((bit_cnt == 9 && edge_cnt == (Prescale - 1)) && PAR_EN)
                ns = PARITY;
            else if ((bit_cnt == 9 && edge_cnt == (Prescale - 1)) && !PAR_EN) 
                ns = STOP;
            else
                ns = DATA;       
        end
        PARITY : begin
            if (edge_cnt == (Prescale - 1) && !Parity_Error)
                ns = STOP;
            else if (edge_cnt == (Prescale - 1) && Parity_Error)
                ns = IDLE; 
            else
                ns = PARITY;          
        end
        STOP : begin
            if (edge_cnt == (Prescale - 1) && (RX_IN || Stop_Error))
                ns = IDLE;
            else if (edge_cnt == (Prescale - 1) && (!RX_IN || !Stop_Error))
                ns = START;
            else
                ns = STOP;           
        end
        default : begin
            ns = IDLE;          
        end        
    endcase   
 end

 ///////////////////////////////output logic/////////////////////////////
 always @(*) begin
    case (cs)
        IDLE : begin
            deser_en = 0;
            par_chk_en = 0;
            strt_chk_en = 0;
            stp_chk_en = 0;
            data_valid_c = 0;
            enable = 0;
            dat_samp_en = 0;          
        end
        START : begin
            deser_en = 0;
            par_chk_en = 0;
            strt_chk_en = 1;
            stp_chk_en = 0;
            data_valid_c = 0;
            enable = 1;
            if(edge_cnt == (Prescale - 2))
                dat_samp_en = 1; 
            else
                dat_samp_en = 0;            
        end
        DATA : begin
            deser_en = 1;
            par_chk_en = 0;
            strt_chk_en = 0;
            stp_chk_en = 0;
            data_valid_c = 0;
            enable = 1;
            if(edge_cnt == (Prescale - 2))
                dat_samp_en = 1; 
            else
                dat_samp_en = 0;         
        end
        PARITY : begin
            deser_en = 0;
            strt_chk_en = 0;
            stp_chk_en = 0;
            data_valid_c = 0;
            enable = 1;
            if(edge_cnt == (Prescale - 2)) begin
                dat_samp_en = 1;
                par_chk_en = 1; 
            end
            else begin
                dat_samp_en = 0;
                par_chk_en = 0; 
            end            
        end
        STOP : begin
            deser_en = 0;
            par_chk_en = 0;
            strt_chk_en = 0;
            enable = 1;
            if(edge_cnt == (Prescale - 2)) begin
                dat_samp_en = 1;
                stp_chk_en = 1;
            end 
            else begin
                dat_samp_en = 0; 
                stp_chk_en = 0;
            end 
            if (!Stop_Error && !Parity_Error && edge_cnt == (Prescale- 1))
                data_valid_c = 1;
                else
                data_valid_c = 0;
        end
        default : begin
            deser_en = 0;
            par_chk_en = 0;
            strt_chk_en = 0;
            stp_chk_en = 0;
            data_valid_c = 0;
            enable = 0;
            dat_samp_en = 0;               
        end 
    endcase    
 end 
 
 //register output
 always @(posedge CLK or negedge RST) begin
    if (!RST)
        data_valid <= 0;
    else 
        data_valid <= data_valid_c;
    
 end
endmodule