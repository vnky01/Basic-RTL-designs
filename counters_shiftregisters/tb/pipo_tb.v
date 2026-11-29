module pipo_tb();
reg clk,rst;
reg [3:0]p;
wire [3:0]q;
pipo pi(clk,rst,p,q);
always #5 clk=!clk;
initial begin
clk=1'b0;rst=1'b0;
#6 rst=1'b1;p=4'b1010;
#5 p=4'b1011;
#5 p=4'b1111;
#20 $finish;
end
endmodule
