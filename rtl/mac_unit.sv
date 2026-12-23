module mac_unit(
    input logic clk,
    input logic rst_n,
    input en,

    input logic signed [7:0]a,
    input logic signed [7:0]b,

    output logic signed [31:0]acc

);
logic signed [7:0] product;

assign product =a*b;

always_ff @(posedge clk or negedge rst_n) begin
    if(!rst_n)
    acc<=32'sd0;

    else if(en)
    acc<=acc+product;

end
endmodule
