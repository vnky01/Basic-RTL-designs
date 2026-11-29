module upcount_tb();
reg clk,rst;
wire [3:0]count;

upcounter dut(clk,rst,count);
always #5 clk=!clk;
initial begin
clk=1'b0;rst=1'b0;
#3 rst=1'b1;
#100 $finish;
end
endmodule
