module SYS_CTRL #(
    parameter ALU_OUT_WIDTH = 16,
    parameter ALU_FUNC_WIDTH = 4,
    parameter ADDR_WIDTH = 4,
    parameter DATA_WIDTH = 8
) (
    //inputs
    input CLK,
    input RST,

    input [ALU_OUT_WIDTH-1:0] ALU_OUT,
    input OUT_Valid,
    
    input [DATA_WIDTH-1:0] RdData,
    input RdData_Valid, 

    input [DATA_WIDTH-1:0] RX_P_DATA,
    input  RX_D_VLD,

    input FIFO_FULL,

    //outputs
    output reg CLK_EN,

    output reg [ALU_FUNC_WIDTH-1:0] ALU_FUN,
    output reg ALU_EN,

    output reg [ADDR_WIDTH-1:0] Address,
    output reg WrEn,
    output reg RdEn,
    output reg [DATA_WIDTH-1:0] WrData,

    output reg [DATA_WIDTH-1:0] TX_P_DATA,
    output reg TX_D_VLD,

    output reg clk_div_en
);

typedef enum bit [3:0] { 
    IDLE = 4'b0000,
    ADDR_WRITE = 4'b0001,
    WRITE = 4'b0011,
    OP_A = 4'b0010,
    OP_B = 4'b0110,
    ALU_FUNC = 4'b0100,
    ALU_RESULT_LSB = 4'b0101,
    ALU_RESULT_MSB = 4'b0111,
    ADDR_READ = 4'b1000,
    READ = 4'b1100
 } state_e;

 state_e cs ,ns;

 reg [ADDR_WIDTH-1:0] w_addr ,r_addr;
 reg [ALU_FUNC_WIDTH-1:0] func_alu;

 /////////////////////////////////// STATE MEMORY ////////////////////////////////////////
 always @(posedge CLK or negedge RST) begin
    if (!RST) begin
        cs <= IDLE;
    end
    else begin
        cs <= ns;
    end  
 end


 ////////////////////////////////// Next State Logic /////////////////////////////////////
 always @(*) begin
    case (cs)
        IDLE :begin
            if (RX_P_DATA == 'hAA  && RX_D_VLD) begin
                ns = ADDR_WRITE;
            end
            else if ( RX_P_DATA == 'hBB && RX_D_VLD) begin
                ns = ADDR_READ;
            end
            else if (RX_P_DATA == 'hCC && RX_D_VLD) begin
                ns = OP_A;
            end
            else if (RX_P_DATA == 'hDD && RX_D_VLD) begin
                ns = ALU_FUNC;
            end
            else begin
                ns = IDLE;
            end           
        end
        ADDR_WRITE :begin
            if (RX_D_VLD) begin
                ns = WRITE;
            end 
            else begin
                ns = ADDR_WRITE;
            end          
        end
        ADDR_READ :begin
            if (RX_D_VLD) begin
                ns = READ;
            end 
            else begin
                ns = ADDR_READ;
            end          
        end
        WRITE :begin
            if (RX_D_VLD) begin
                ns = IDLE;
            end 
            else begin
                ns = WRITE;
            end
        end
        READ :begin
            if (RdData_Valid && !FIFO_FULL) begin
                ns = IDLE;
            end 
            else begin
                ns = READ;
            end
        end
        OP_A :begin
            if (RX_D_VLD) begin
                ns = OP_B;  
            end
            else begin
                ns = OP_A;
            end                      
        end
        OP_B :begin
            if (RX_D_VLD) begin
                ns = ALU_FUNC;  
            end
            else begin
                ns = OP_B;
            end            
        end
        ALU_FUNC :begin
            if (RX_D_VLD) begin
                ns = ALU_RESULT_LSB;  
            end
            else begin
                ns = ALU_FUNC;
            end          
        end
        ALU_RESULT_LSB : begin
            //add or multiply
            if((ALU_FUN == 4'b0000 || ALU_FUN == 4'b0010) && OUT_Valid && !FIFO_FULL)begin
                ns = ALU_RESULT_MSB; 
            end                
            else if (OUT_Valid && !FIFO_FULL) begin
                ns = IDLE;
            end
            else begin
                ns = ALU_RESULT_LSB;
            end
        end
        ALU_RESULT_MSB : begin
            if (!FIFO_FULL) begin
                ns = IDLE;
            end
            else begin
                ns = ALU_RESULT_MSB;
            end
        end
        default : ns = IDLE;       
    endcase
 end
    


////////////////////////////////////// Output Logic ///////////////////////////////////////
 always @(*) begin
            CLK_EN = 1'b0;
            ALU_FUN = 'd0;
            ALU_EN = 1'b0;
            Address = 'd0;
            WrEn = 1'b0;
            RdEn = 1'b0;
            WrData = 'd0;
            TX_P_DATA = 'd0;
            TX_D_VLD = 1'b0;
            clk_div_en = 1'b0;

    case (cs)
        IDLE :begin
            clk_div_en = 1'b1;           
        end
        ADDR_WRITE :begin
            Address = RX_P_DATA;
            clk_div_en = 1'b1;           
        end
        ADDR_READ :begin
            Address = RX_P_DATA;
            clk_div_en = 1'b1;           
        end
        WRITE :begin
            Address = w_addr;
            if(RX_D_VLD)begin
            WrEn = 1'b1;
            RdEn = 1'b0;
            end
            WrData = RX_P_DATA;
            clk_div_en = 1'b1;
            
        end
        READ : begin
            Address = r_addr;
            WrEn = 1'b0;
            RdEn = 1'b1;
            TX_P_DATA = RdData;
            if (RdData_Valid && !FIFO_FULL) begin
                TX_D_VLD = 1'b1;
            end 
            else begin
                TX_D_VLD = 1'b0;
            end           
            clk_div_en = 1'b1;             
        end
        OP_A :begin
            Address = 'd0;
            WrEn = 1'b1;
            RdEn = 1'b0;
            WrData = RX_P_DATA;
            clk_div_en = 1'b1;
            
        end
        OP_B :begin
            Address = 'd1;
            WrEn = 1'b1;
            RdEn = 1'b0;
            WrData = RX_P_DATA;
            clk_div_en = 1'b1;
            
        end
        ALU_FUNC :begin
            CLK_EN = 1'b1;
            ALU_FUN = RX_P_DATA;
            ALU_EN = 1'b1;
            clk_div_en = 1'b1;           
        end
        ALU_RESULT_LSB :begin
            CLK_EN = 1'b1;
            ALU_FUN = func_alu;
            TX_P_DATA = ALU_OUT[DATA_WIDTH-1:0];
            if(OUT_Valid && !FIFO_FULL)begin
                TX_D_VLD = 1'b1;
            end 
            else begin
                TX_D_VLD = 1'b0;
            end 
            clk_div_en = 1'b1;            
        end 
        ALU_RESULT_MSB :begin
            CLK_EN = 1'b1;
            TX_P_DATA = ALU_OUT[ALU_OUT_WIDTH-1:DATA_WIDTH];
            if(OUT_Valid && !FIFO_FULL)begin
                TX_D_VLD = 1'b1;
            end 
            else begin
                TX_D_VLD = 1'b0;
            end 
            clk_div_en = 1'b1;            
        end
        default :begin
            CLK_EN = 1'b0;
            ALU_FUN = 'd0;
            ALU_EN = 1'b0;
            Address = 'd0;
            WrEn = 1'b0;
            RdEn = 1'b0;
            WrData = 'd0;
            TX_P_DATA = 'd0;
            TX_D_VLD = 1'b0;
            clk_div_en = 1'b0;
            
        end       
    endcase
 end

 
 always @(posedge CLK or negedge RST) begin
    if(!RST)begin
        w_addr <= 0;
        r_addr <= 0;
        func_alu <= 0;
    end
    else begin
        if(cs == ADDR_WRITE)
            w_addr <= Address;
        else if (cs == ADDR_READ)
            r_addr <= Address;
        else if (cs == ALU_FUNC)
            func_alu <= ALU_FUN;
    end
    
 end

endmodule