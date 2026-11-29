module piso(clk, rst, load, p, q, out);

  input clk, rst, load;
  input [3:0] p;

  output reg [3:0] q;
  output out;

  always @(posedge clk or negedge rst) begin
    if (!rst)
      q <= 4'b0000;

    else if (load)
      q <= p;

    else
      q <= {1'b0, q[3:1]};
  end

  assign out = q[0];

endmodule
