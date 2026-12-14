`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.12.2026 21:23:55
// Design Name: 
// Module Name: RCA_8_bit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module RCA_8_bit(

input wire [7:0] a ,
input wire [7:0] b,
input wire Cin,
output wire [7:0] s,
output wire Cout



);
  wire [6:0] c ;   
    
    FA RCA_8_bit0 (.a(a[0]),.b(b[0]),.cin(Cin),.sum(s[0]),.cout(c[0]));
    FA RCA_8_bit1 (.a(a[1]),.b(b[1]),.cin(c[0]),.sum(s[1]),.cout(c[1]));
    FA RCA_8_bit2 (.a(a[2]),.b(b[2]),.cin(c[1]),.sum(s[2]),.cout(c[2]));
    FA RCA_8_bit3 (.a(a[3]),.b(b[3]),.cin(c[2]),.sum(s[3]),.cout(c[3]));
    FA RCA_8_bit4 (.a(a[4]),.b(b[4]),.cin(c[3]),.sum(s[4]),.cout(c[4]));
    FA RCA_8_bit5 (.a(a[5]),.b(b[5]),.cin(c[4]),.sum(s[5]),.cout(c[5]));
    FA RCA_8_bit6 (.a(a[6]),.b(b[6]),.cin(c[5]),.sum(s[6]),.cout(c[6]));
    FA RCA_8_bit7 (.a(a[7]),.b(b[7]),.cin(c[6]),.sum(s[7]),.cout(Cout));
    
    
endmodule
