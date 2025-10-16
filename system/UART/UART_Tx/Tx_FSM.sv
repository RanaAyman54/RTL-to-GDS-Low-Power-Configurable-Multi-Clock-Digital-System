module Tx_FSM (
    input CLK ,RST,
    input Data_Valid,
    input PAR_EN,
    input ser_done,
    output reg ser_en,
    output reg [1:0] mux_sel,
    output reg busy
);

reg busy_c;

////////////////////////state encoding///////////////////////////
// localparam IDLE = 3'b000;
// localparam START = 3'b001;
// localparam DATA = 3'b011;
// localparam PARITY = 3'b010;
// localparam STOP = 3'b110;

// reg [2:0] cs,ns;

typedef enum bit [2:0] { 
    STOP = 3'b000,
    IDLE = 3'b001,
    START = 3'b011,
    DATA = 3'b010,
    PARITY = 3'b110
 } state_e;

 state_e cs ,ns;

////////////////////////state memory///////////////////////////
always @(posedge CLK or negedge RST) begin
    if(!RST) begin
        cs <= IDLE;
    end
    else begin
        cs <= ns;
    end   
end

////////////////////////next state logic///////////////////////////
always @(*) begin
    case (cs)
        IDLE : begin
            if(Data_Valid)
                ns = START;
            else
                ns = IDLE;            
        end
        START : begin
            ns = DATA;           
        end
        DATA : begin
            if(!ser_done)
                ns = DATA;
            else if (ser_done && PAR_EN)
                ns = PARITY;
            else if (ser_done && !PAR_EN)
                ns = STOP;
            else
                ns = IDLE;         
        end
        PARITY : begin
            ns = STOP;           
        end
        STOP : begin
            ns = IDLE;            
        end
        default : begin
            ns = IDLE;
            
        end
        
    endcase
    
end

////////////////////////output logic///////////////////////////
always @(*) begin
    case (cs)
        IDLE : begin
            ser_en = 1'b0;
            mux_sel = 2'b01;
            busy_c = 1'b0;            
        end
        START : begin
            ser_en = 1'b0;
            mux_sel = 2'b00 ;
            busy_c = 1'b1;           
        end
        DATA : begin
            ser_en = 1'b1;
            mux_sel = 2'b10 ;
            busy_c = 1'b1; 
        end
        PARITY : begin
            ser_en = 1'b0;
            mux_sel = 2'b11;
            busy_c = 1'b1; 
        end
        STOP : begin
            ser_en = 1'b0;
            mux_sel = 2'b01;
            busy_c = 1'b1; 
        end
        default : begin
            ser_en = 1'b0;
            mux_sel = 2'b01;
            busy_c = 1'b0; 
        end
        
    endcase    
end

//register output
always @(posedge CLK or negedge RST) begin
    if(!RST) begin
       busy <= 0; 
    end
    else begin
        busy <= busy_c;
    end
    
end
    
endmodule