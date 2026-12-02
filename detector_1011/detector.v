module detector(clk,rst,in,out);
input clk,rst;
input  in;
output reg out;
localparam s0=2'b0;
localparam s1=2'b01;
localparam s2=2'b10;
localparam s3=2'b11;
reg [1:0]ps,ns;

always@(posedge clk or negedge rst) begin
if(!rst)
ps<=s0;
else
ps<=ns;
end

always@(*) begin
case(ps)
s0: begin ns=(in==1)?s1:s0; out=0;end
s1: begin ns=(in==0)?s2:s2;out=0; end
s2: begin ns=(in==1)?s3:s0;out=0;end
s3: begin if(ns==1) begin
ns=s0;out=1'b1;
end
else
ns=s2;out=1'b0; end
endcase
end
endmodule
