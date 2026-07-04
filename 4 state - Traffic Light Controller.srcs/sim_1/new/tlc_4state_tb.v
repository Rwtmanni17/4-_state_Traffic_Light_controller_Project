`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.07.2026 17:29:41
// Design Name: 
// Module Name: tlc_4state_tb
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


module tlc_4state_tb();
reg clk,rst;
wire [2:0] ns_light;
wire [2:0] ew_light;

tlc_4_state dut (clk,rst,ns_light,ew_light);

initial
begin
clk = 0;
end 
    
    always #5 clk = ~clk;
    
    initial
    begin
    $monitor("clk is %b,rst is %b,ns_light is %b,ew_light is %b",clk,rst,ns_light,ew_light);
    clk = 0;
    rst = 1;
    #10;
    rst = 0;
    
    #100;
    $finish;
    
    end
endmodule
