`timescale 1ns / 1ps
module tb_cla4b;
reg [3:0] a,b;
reg clk,rst,c0;
wire [4:0] y;
cla4b uut(
    .a(a),
    .b(b),
    .clk(clk),.rst(rst),
    .c0(c0),.y(y)
);
integer i;
initial
begin
$dumpfile("cla4b.vcd");
$dumpvars(0,tb_cla4b);
rst=1'b1;c0=1'b0;b=4'b1111;clk=1'b0;
#3 rst=1'b0;
for (i=0;i<=15;i=i+1)
begin
a=i;
#10;
end
#50;
$finish;
end
always #5 clk=~clk;
endmodule
