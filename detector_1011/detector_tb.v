module detect_tb();
reg clk,rst,in;
wire out;

detector dut(clk,rst,in,out);
always #5 clk=!clk;
initial begin 
clk=1'b0;rst='b0;
#5 rst=1'b1; in=1'b0;
#10 in=1'b1; #10 in=1'b0;
#10 in=1'b1; #10 in=1'b1;
#10 in=1'b0;
#50 $finish;
end
endmodule
