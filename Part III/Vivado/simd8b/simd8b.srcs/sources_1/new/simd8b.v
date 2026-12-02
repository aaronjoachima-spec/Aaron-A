`timescale 1ns/1ps
module cla4b(a,b,c0,sum,cout);
input [3:0] a,b;
input c0;
output [3:0] sum;
output cout;
wire s0,s1,s2,s3,g0,g1,g2,g3,p0,p1,p2,p3,c1,c2,c3,c4;
assign g0=a[0]&b[0];
assign g1=a[1]&b[1];
assign g2=a[2]&b[2];
assign g3=a[3]&b[3];
assign p0=a[0]^b[0];
assign p1=a[1]^b[1];
assign p2=a[2]^b[2];
assign p3=a[3]^b[3];
assign c1=g0|(p0&c0);
assign c2=g1|(p1&g0)|(p1&p0&c0);
assign c3=g2|(p2&g1)|(p2&p1&g0)|(p2&p1&p0&c0);
assign c4=g3|(p3&g2)|(p3&p2&g1)|(p3&p2&p1&g0)|(p3&p2&p1&p0&c0);
assign s0=a[0]^b[0]^c0;
assign s1=a[1]^b[1]^c1;
assign s2=a[2]^b[2]^c2;
assign s3=a[3]^b[3]^c3;
assign sum={s3,s2,s1,s0};
assign cout=c4;
endmodule
module simd8b(a,b,sum,sel,clk,rst,cin1,cin2,cout1,cout2);
input [7:0] a,b;
input sel,clk,rst,cin1,cin2;
output reg [7:0] sum;
output reg cout1,cout2;
reg [7:0] a1,b1;
reg cin1int,cin2int;
wire [3:0] sum1,sum2;
wire cout1int,cout2int,cinsel,cout1intsel;
always@(posedge clk or posedge rst)
begin
if (rst==1'b1)
    begin
    a1<=8'b00000000; b1<=8'b00000000;
    cin1int<=1'b0;cin2int<=1'b0;
    end
else
    begin
    a1<=a; b1<=b;
    cin1int<=cin1; cin2int<=cin2;
    end
end
assign cinsel=(sel==1'b0)?cout1int:cin2int;
assign cout1intsel=(sel==1'b0)?0:cout1int;
cla4b uut1(
    .a(a1[3:0]),.b(b1[3:0]),
    .c0(cin1int),.sum(sum1),
    .cout(cout1int)
);
cla4b uut2(
    .a(a1[7:4]),.b(b1[7:4]),
    .c0(cinsel),.sum(sum2),
    .cout(cout2int)
);
always@(posedge clk or posedge rst)
begin
if (rst==1'b1)
    begin
    cout1<=1'b0; cout2<=1'b0;
    sum<=8'b00000000;
    end
else
    begin
    cout1<=cout1intsel; cout2<=cout2int;
    sum<={sum2,sum1};
    end
end
endmodule