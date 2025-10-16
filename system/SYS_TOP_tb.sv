module SYS_TOP_tb ;

    parameter ALU_OUT_WIDTH_tb = 16;
    parameter ALU_FUNC_WIDTH_tb = 4;
    parameter ADDR_WIDTH_tb = 4;
    parameter DATA_WIDTH_tb = 8;
    parameter FIFO_DEPTH_tb = 4;
    parameter FIFO_NUM_STAGES_tb = 2;
    parameter RST_SYNC_NUM_STAGES_tb = 2;
    parameter DATA_SYNC_NUM_STAGES_tb = 2;
    parameter DIV_RATIO_tb = 8;

    reg RST_N_tb;
    reg REF_CLK_tb;
    reg UART_CLK_tb;
    reg UART_RX_IN_tb;

    wire UART_TX_O_tb;
    wire parity_error_tb;
    wire framing_error_tb;

    integer error_count = 0,correct_count = 0;
    reg parity_bit;
    reg [ALU_OUT_WIDTH_tb-1:0] Result;
    int k;

    SYS_TOP #(
        .ALU_OUT_WIDTH(ALU_OUT_WIDTH_tb),
        .ALU_FUNC_WIDTH(ALU_FUNC_WIDTH_tb),
        .ADDR_WIDTH(ADDR_WIDTH_tb),
        .DATA_WIDTH(DATA_WIDTH_tb),
        .FIFO_DEPTH(FIFO_DEPTH_tb),
        .FIFO_NUM_STAGES(FIFO_NUM_STAGES_tb),
        .RST_SYNC_NUM_STAGES(RST_SYNC_NUM_STAGES_tb),
        .DATA_SYNC_NUM_STAGES(DATA_SYNC_NUM_STAGES_tb),
        .DIV_RATIO(DIV_RATIO_tb)
    ) DUT (
        .RST_N(RST_N_tb),
        .REF_CLK(REF_CLK_tb),
        .UART_CLK(UART_CLK_tb),
        .UART_RX_IN(UART_RX_IN_tb),
        .UART_TX_O(UART_TX_O_tb),
        .parity_error(parity_error_tb),
        .framing_error(framing_error_tb)
    );

    parameter UART_CLK_PERIOD = 271 ;//115.2 KHz *32 = 3.6864 MHz
    parameter CLK_PERIOD_Tx = 8680; //115.2 KHZ
    parameter REF_CLK_PERIOD = 10 ;// 100 MHz

    always #(UART_CLK_PERIOD/2) UART_CLK_tb = ~UART_CLK_tb;
    always #(REF_CLK_PERIOD/2) REF_CLK_tb = ~REF_CLK_tb;

    initial begin
        $dumpfile("System.vcd") ;       
        $dumpvars;

        initialize();
        reset();

    
        //write operation
        drive_FRAME(0,8'hAA,0,1);
        drive_FRAME(0,8'h04,1,1);
        drive_FRAME(0,8'h54,1,1);
        
        drive_FRAME(0,8'hAA,0,1);
        drive_FRAME(0,8'h05,0,1);
        drive_FRAME(0,8'hAB,1,1);

        drive_FRAME(0,8'hAA,0,1);
        drive_FRAME(0,8'h0F,0,1);
        drive_FRAME(0,8'h28,0,1);


        //read operation
        drive_FRAME(0,8'hBB,0,1);
        drive_FRAME(0,8'h04,1,1);
        wait(DUT.uart.TX_IN_V ) 
        #(CLK_PERIOD_Tx*2.5);//2 clk from tx_valid to start tx send data 0.5 clk to capture at negedge of clk
        check_TX_OUT(11,32'b11_0101_0100_0);// 1 1 5 4 0

        drive_FRAME(0,8'hBB,0,1);
        drive_FRAME(0,8'h05,0,1);
        wait(DUT.uart.TX_IN_V ) 
        #(CLK_PERIOD_Tx*2.5);
        check_TX_OUT(11,32'b11_1010_1011_0);// 1 1 a b 0

        drive_FRAME(0,8'hBB,0,1);
        drive_FRAME(0,8'h0F,0,1);
        wait(DUT.uart.TX_IN_V ) 
        #(CLK_PERIOD_Tx*2.5);
        check_TX_OUT(11,32'b10_0010_1000_0); // 1 0 2 8 0

        //alu operation with operands 
        //add 15
        drive_FRAME(0,8'hCC,0,1);
        drive_FRAME(0,8'h05,0,1);
        drive_FRAME(0,8'h0A,0,1);
        drive_FRAME(0,8'h00,0,1);
        wait(DUT.uart.TX_IN_V ) 
        #(CLK_PERIOD_Tx*2.5);
        check_TX_OUT(11,32'b10_0000_1111_0);// 15 
        #(CLK_PERIOD_Tx);//as add need to frames
        check_TX_OUT(11,32'b10_0000_0000_0);



        //alu operation with no operands
        //subtract -5 1111_1011
        drive_FRAME(0,8'hDD,0,1);
        drive_FRAME(0,8'h01,1,1);
        wait(DUT.uart.TX_IN_V ) 
        #(CLK_PERIOD_Tx*2.5);
        check_TX_OUT(11,32'b11_1111_1011_0);

        //alu operation with operands 
        //multiply 20000 0100_1110_0010_0000 
        drive_FRAME(0,8'hCC,0,1);
        drive_FRAME(0,8'hC8,1,1);
        drive_FRAME(0,8'h64,1,1);
        drive_FRAME(0,8'h02,1,1);
        wait(DUT.uart.TX_IN_V ) 
        #(CLK_PERIOD_Tx*2.5);
        check_TX_OUT(11,32'b11_0010_0000_0);
        #(CLK_PERIOD_Tx);//as multiply need to frames
        check_TX_OUT(11,32'b10_0100_1110_0);

        //alu operation with no operands
        //nand 8'hBF 1011_1111
        drive_FRAME(0,8'hDD,0,1);
        drive_FRAME(0,8'h06,0,1);
        wait(DUT.uart.TX_IN_V ) 
        #(CLK_PERIOD_Tx*2.5);
        check_TX_OUT(11,32'b11_1011_1111_0);

         //write operation to change uart config
        drive_FRAME(0,8'hAA,0,1);
        drive_FRAME(0,8'h02,1,1);
        drive_FRAME(0,8'h43,1,1); //odd parity prescale 16 0100_0011

        //AND 
        drive_FRAME(0,8'hCC,1,1);
        drive_FRAME(0,8'hD2,1,1);//1101_0010 210
        drive_FRAME(0,8'h32,0,1);//0011_0010 50
        drive_FRAME(0,8'h04,0,1);
        wait(DUT.uart.TX_IN_V ) 
        #(CLK_PERIOD_Tx*2.5);
        check_TX_OUT(11,32'b11_0001_0010_0);//0001_0010

        //divide 
        drive_FRAME(0,8'hDD,1,1);
        drive_FRAME(0,8'h03,1,1);
        wait(DUT.uart.TX_IN_V ) 
        #(CLK_PERIOD_Tx*2.5);
        check_TX_OUT(11,32'b10_0000_0100_0); //4.2 make it 4

        //GT
        drive_FRAME(0,8'hDD,1,1);
        drive_FRAME(0,8'h0B,0,1);
        wait(DUT.uart.TX_IN_V ) 
        #(CLK_PERIOD_Tx*2.5);
        check_TX_OUT(11,32'b10_0000_0010_0);// expect 2

       //shift right A>>1 1101_0010 210 >> 1 0110_1001
        drive_FRAME(0,8'hDD,1,1);
        drive_FRAME(0,8'h0D,0,1);
        wait(DUT.uart.TX_IN_V ) 
        #(CLK_PERIOD_Tx*2.5);
        check_TX_OUT(11,32'b11_0110_1001_0);

        repeat(10)begin //to make sure fifo didn't get full
        //read operation
        drive_FRAME(0,8'hBB,1,1);
        drive_FRAME(0,8'h04,0,1);

        drive_FRAME(0,8'hBB,1,1);
        drive_FRAME(0,8'h05,1,1);
        end

        //wrong parity  write operation fail  and parity error get high
        drive_FRAME(0,8'hAA,0,1);
        drive_FRAME(0,8'h06,1,1);
        drive_FRAME(0,8'h43,0,1);

        #(CLK_PERIOD_Tx);


        $display("at the end of simulation error count = %d correct_count = %d",error_count,correct_count);
     $stop();

    end

    task initialize;
        begin
        UART_CLK_tb = 0;
        REF_CLK_tb = 0;
        UART_RX_IN_tb = 0;
        end
    endtask

    task reset;
        begin
        RST_N_tb = 1;
        @(negedge UART_CLK_tb);
        RST_N_tb = 0;//assert reset
        @(negedge REF_CLK_tb);
        @(negedge UART_CLK_tb);
        RST_N_tb = 1;//deassert reset
        end
    endtask

    task drive_FRAME (input start_bit  , input [DATA_WIDTH_tb-1:0] data ,input par_bit , input stop_bit );
    begin
    UART_RX_IN_tb = start_bit;
    #CLK_PERIOD_Tx
    UART_RX_IN_tb = data[0];
    #CLK_PERIOD_Tx
    UART_RX_IN_tb = data[1];
    #CLK_PERIOD_Tx
    UART_RX_IN_tb = data[2];
    #CLK_PERIOD_Tx
    UART_RX_IN_tb = data[3];
    #CLK_PERIOD_Tx
    UART_RX_IN_tb = data[4];
    #CLK_PERIOD_Tx
    UART_RX_IN_tb = data[5];
    #CLK_PERIOD_Tx
    UART_RX_IN_tb = data[6];
    #CLK_PERIOD_Tx
    UART_RX_IN_tb = data[7];   
    if(DUT.reg_file.REG2[0] == 1) begin
        #CLK_PERIOD_Tx
        UART_RX_IN_tb = par_bit;
    end
    if (parity_error_tb) begin
        #CLK_PERIOD_Tx;
    end
    else begin
    #CLK_PERIOD_Tx
    UART_RX_IN_tb = stop_bit;
    #CLK_PERIOD_Tx;
    end      
    end 
    endtask

   task check_TX_OUT (input int frame_width , expec_out);
    begin
            for ( k = 0 ; k < frame_width ; k = k + 1) begin
            if( UART_TX_O_tb != expec_out[k] || DUT.uart.TX_OUT_V != 1) begin
                error_count = error_count + 1 ;
                $display("error count at time %t  k = %d tx out = %b  busy = %b ",$time(),k,UART_TX_O_tb,DUT.uart.TX_OUT_V);                
            end 
            else
                correct_count = correct_count + 1 ;  
            #CLK_PERIOD_Tx;                           
         
            end      
    end
   endtask
 
endmodule