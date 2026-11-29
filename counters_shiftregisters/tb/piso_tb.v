module piso_tb();
reg clk,rst,load;
reg [3:0]p;
wire [3:0]q;
wire out;

piso pi(clk, rst, load, p, q, out);
always #5 clk=!clk;
initial begin 
clk=1'b0; rst=1'b0;
#6 rst=1'b1;
load=1'b1;p=4'b1011;
#5 load=1'b0;
#6 load =1'b1; p=4'b1010;
#1 load=1'b1;
#50 $finish;
end
endmodule
