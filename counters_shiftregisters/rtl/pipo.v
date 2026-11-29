module pipo(clk,rst,p,q);
  input clk,rst;
  input [3:0]p;
  output reg [3:0]q;
  always@(posedge clk or negedge rst) begin
    if(!rst)
      q<=4'b0;
    else
      q<=p;
  end
endmodule
