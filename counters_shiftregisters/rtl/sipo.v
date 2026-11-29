module sipo(clk,rst,d,out);
  input clk,rst,d;
  output [3:0]out;
  reg [3:0]q;
  always@(posedge clk or negedge rst) begin
    if(!rst)
      q<=4'b0;
    else
      q<={d,q[3:1]};
  end
  assign out=q;
endmodule
