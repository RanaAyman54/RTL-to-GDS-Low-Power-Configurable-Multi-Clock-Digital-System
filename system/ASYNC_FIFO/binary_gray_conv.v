module binary_gray_conv #(
    parameter WIDTH = 4
) (
    input [WIDTH-1:0] binary,
    output reg [WIDTH-1:0] gray
);

integer i;

always @(*) begin
    gray[WIDTH-1] = binary[WIDTH-1];
    for (i = 0 ; i < WIDTH - 1 ; i = i + 1 )begin
        gray[i] = binary[i+1] ^ binary[i];        
    end
end
    
endmodule