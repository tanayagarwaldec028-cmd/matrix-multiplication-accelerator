`timescale 1ns/1ps
module processing_element_tb;
logic clk;
logic rst_n;
logic en;

logic signed[7:0]a_in;
logic signed[7:0]b_in;
logic signed[7:0]a_out;
logic signed[7:0]b_out;

logic signed[31:0]acc;

processing_element dut(
    .clk(clk),
    .rst_n(rst_n),
    .en(en),
    .a_in(a_in),
    .b_in(b_in),
    .a_out(a_out),
    .b_out(b_out),
    .acc(acc)
);

initial clk=0;
always #5clk=~clk;

initial begin
    $dumpfile("pe.vcd");
    $dumpvars(0,processing_element_tb);

    rst_n=0;
    en=0;
    a_in=0;
    b_in=0;

    #12 rst_n=1;

    @(negedge clk)
    en=1;
    a_in=5;
    b_in=3;

    @(negedge clk)
    a_in=2;
    b_in=4;

    @(negedge clk)
    a_in=3;
    b_in=6;

    @(negedge clk)
    en=0;
    a_in=7;
    b_in=2;

    @(negedge clk);
    en=1;
    a_in=-2;
    b_in=5;

    @(posedge clk);
    #1
    $display("-----------");
    $display("final accumulation =%0d",acc);
    $display("final a_out=%0d",a_out);
    $display("final b_out=%0d",b_out);
    $display("------------");
    if(acc==32'd31)
    $display("test passed");
    else
    $display("test failed");
    #10
    $finish;
end
initial begin
    $monitor(
        "Time=%0t|en=%b|a_in=%0d|b_in=%0d|a_out=%0d|b_out=%0d|acc=%0d",$time,en,a_in,b_in,a_out,b_out,acc); 
end
endmodule