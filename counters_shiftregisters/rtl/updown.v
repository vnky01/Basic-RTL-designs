module updown(clk,rst,ctrl,count);
  input clk,rst,ctrl;
  output reg [3:0]count;
  always@(posedge clk or negedge rst) begin
    if(!rst)
      count<=4'b0;
    else if(ctrl)
      count<=count+1;
    else
      count<=count-1;
  end
endmodule
