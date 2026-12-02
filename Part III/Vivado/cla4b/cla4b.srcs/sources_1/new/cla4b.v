`timescale 1ns / 1ps
module cla4b(a,b,c0,clk,rst,y);
input [3:0] a,b;
input clk,rst,c0;
output [4:0] y;
reg [3:0] a1,b1,sum;
reg cout;
wire s0,s1,s2,s3,g0,g1,g2,g3,p0,p1,p2,p3,c1,c2,c3,c4;
always@(posedge clk or posedge rst)
begin
if (rst==1'b1)
    begin
    a1<=4'b0000;
    b1<=4'b0000;
    cout<=1'b0;
    sum<=4'b0000;
    end
else
    begin
    a1<=a;b1<=b;
    cout<=c4;
    sum<={s3,s2,s1,s0};
    end
end
assign g0=a1[0]&b1[0];
assign g1=a1[1]&b1[1];
assign g2=a1[2]&b1[2];
assign g3=a1[3]&b1[3];
assign p0=a1[0]^b1[0];
assign p1=a1[1]^b1[1];
assign p2=a1[2]^b1[2];
assign p3=a1[3]^b1[3];
assign c1=g0|(p0&c0);
assign c2=g1|(p1&g0)|(p1&p0&c0);
assign c3=g2|(p2&g1)|(p2&p1&g0)|(p2&p1&p0&c0);
assign c4=g3|(p3&g2)|(p3&p2&g1)|(p3&p2&p1&g0)|(p3&p2&p1&p0&c0);
assign s0=a1[0]^b1[0]^c0;
assign s1=a1[1]^b1[1]^c1;
assign s2=a1[2]^b1[2]^c2;
assign s3=a1[3]^b1[3]^c3;
assign y={cout,sum[3:0]};
endmodule
