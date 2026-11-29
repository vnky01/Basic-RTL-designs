module siso_tb();
reg clk,rst,d;
wire [3:0]q;
wire out;
siso si(clk,rst,d,q,out);
always #5 clk= !clk;
initial begin
rst=1'b0;clk=1'b0;
#6 rst=1'b1;
d=1'b0;
#5 d=1'b1;
#5 d=1'b0;
#5 d=1'b1;
#5 d=1'b1;
#50 $finish;
end
endmodule
