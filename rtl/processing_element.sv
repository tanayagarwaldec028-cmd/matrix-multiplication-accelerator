module processing_element(
    input logic clk,
    input logic rst_n,
    input logic en,

    input logic signed[7:0]a_in,
    input logic signed[7:0]b_in,
    output logic signed[7:0]a_out,
    output logic signed[7:0]b_out,
    output logic signed[31:0]acc
);

logic signed [15:0]product;

assign product=a_in*b_in;
always_ff @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        a_out<=8'sd0;
        b_out<=8'sd0;
        acc<=32'sd0;
    end
    else if(en) begin
        a_out<=a_in;
        b_out<=b_in;
        acc<=acc+product;
    end
end
endmodule