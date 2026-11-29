//right shift and gives lsb output
module siso(clk,rst,q,out);
  input clk,rst;
  output reg [3:0]q;
  output out;
  always@(posedge clk or negedge rst) begin
    if(rst)
      q<=4'b0;
    else
      q<={1'b0,q[3:1]};
  end
  assign out=q[0];
endmodule
