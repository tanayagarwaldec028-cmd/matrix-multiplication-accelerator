module mac_tb;
     logic clk;
     logic rst_n;
     logic en;
     
     logic signed [7:0]a;
     logic signed [7:0]b;

     logic signed [31:0]acc;

     mac_unit dut(
        .clk(clk),
        .rst_n(rst_n),
        .en(en),
        .a(a),
        .b(b),
        .acc(acc)
     );
     initial begin
        clk = 0;
        forever #5 clk=~clk;
     end

     initial begin
        $dumpfile("mac.vcd");
        $dumpvars(0,mac_tb);

        rst_n=0;
        en=0;
        a=0;
        b=0;

        #12
        rst_n=1;

        @(negedge clk);
        a=5;
        b=3;
        en=1;

        @(negedge clk);
        a=4;
        b=2;

        @(negedge clk);
        a=-3;
        b=4;

        @(negedge clk);
        en=0;

        @(negedge clk);
        a=2;
        b=5;
        en=1;

        @(negedge clk);

        $display("FINAL ACC=0D,acc");

        #10
        $finish;

     end

     initial begin
        $monitor("Time=%0t | A=%0d | B=%0d | EN =%b |ACC=%0d",$time,a,b,en,acc);
     end
     endmodule