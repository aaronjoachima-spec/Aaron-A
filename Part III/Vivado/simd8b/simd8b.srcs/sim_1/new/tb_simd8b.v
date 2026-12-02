`timescale 1ns / 1ps
module tb_simd8b;
reg [7:0] a,b;
reg sel,clk,rst,cin1,cin2;
wire [7:0] sum;
wire cout1,cout2;
simd8b uut(
    .a(a),
    .b(b),.sel(sel),
    .clk(clk),.rst(rst),
    .cin1(cin1),.cin2(cin2),
    .sum(sum),.cout1(cout1),
    .cout2(cout2)
);
integer i;
initial
begin
$dumpfile("simd8b.vcd");
$dumpvars(0,tb_simd8b);
rst=1'b1;cin1=1'b0;b=8'b11111111;clk=1'b0;sel=1'b0;cin2=1'b0;
#3 rst=1'b0;
for (i=0;i<=15;i=i+1)
begin
a=i;
#10;
end
sel=1'b1;cin1=1'b1;cin2=1'b1;
#50;
$finish;
end
always #5 clk=~clk;
endmodule;