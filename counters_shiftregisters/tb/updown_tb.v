module updown_tb();
reg clk,rst;
reg ctrl;
wire [3:0]count;
updown dut(clk,rst,ctrl,count);
always #5 clk= !clk;
initial begin
clk=1'b0; rst=1'b0;
#6 rst=1'b1;ctrl=1'b0;
#50 ctrl = 1'b1;
#100 $finish;
end
endmodule
