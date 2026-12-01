module traficcontrol_tb();
reg clk,rst;
wire a_red,a_yellow, a_green, b_red, b_yellow, b_green;

traffic_controller dut(clk,rst,a_red,a_yellow, a_green, b_red, b_yellow, b_green);

always #5 clk=~clk;
initial begin
clk=1'b0; rst=1'b0;
#5 rst=1'b1;
#500 $finish ;
end
endmodule
