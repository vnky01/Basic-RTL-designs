module siso_tb();
  reg clk,rst;
  reg [3:0]q;
  wire [3:0]out;
  
  siso si(clk,rst,q,out);
  always #5 clk = !clk;
  initial begin
    rst=1'b0;clk=1'b0;
    #6 rst=1'b1;
    q<=4'b1011;
    #20 q<=4'b1010;
  #10 $finish;
  end
endmodule
