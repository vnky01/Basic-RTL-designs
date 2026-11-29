module piso(clk,rst,d,q,out);
  input clk,rst;
  input d;
  input [3:0]q;
  output out;
  always@(posedge clk or negedge rst) begin
    if(!rst)
      q<=0;
    else begin
      q[0]<=d;
      q[1]<=q[0];
      q[2]<=q[1];
      q[3]<=q[2];
    end
  end
  always@(posedge clk) begin
    q<={1'b0,q[3:1]};
  end
  assign out=q[0];
endmodule
    
    
