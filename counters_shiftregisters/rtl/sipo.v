module sipo(clk,rst,out);
  input clk,rst;
  output [3:0]out;
  reg [3:0]q;
  always@(posedge clk or negedge rst) begin
    if(rst)
      q<=4'b0;
    else
      q<={1'b0,q[3:1]};
  end
  assign out=q;
endmodule
