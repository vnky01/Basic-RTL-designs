module upcounter_tb();
  reg clk, rst;
  wire [3:0]count;
  upcounter uc(clk,rst,count);
  always #5 clk=!clk;
  initial begin
    rst=1'b0;clk = 1'b0;
    #7 rst=1'b1;
  end
endmodule
