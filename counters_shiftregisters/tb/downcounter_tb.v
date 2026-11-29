module downcounter_tb();
  reg clk,rst;
  wire [3:0]count;
  
  downcounter dc(clk,rst,count);
  always #5 clk = !clk;
  initial begin
    rst=1'b1; clk=1'b0;
    #6 rst = 1'b0;
  end
endmodule
