`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.07.2026 23:36:27
// Design Name: 
// Module Name: tlc_4_state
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


module tlc_4_state(
input clk,rst,
output reg [2:0] ns_light, // 3 bits because they will store colours like red ,green ,yellow
output reg [2:0] ew_light
);
    parameter 
    s0 = 2'b00,
    s1 = 2'b01,
    s2 = 2'b10,
    s3 = 2'b11;
    
    parameter
    RED = 3'b100,
    YELLOW = 3'b010,
    GREEN = 3'b001;
    
    reg [1:0] present_state, next_state; // 2 bits because they will store state like s0,s1,s2
    
    always@(posedge clk)
    begin
    if(rst)
    present_state <= s0;
    else
    present_state <= next_state;
    end
    
    always@(*)
    begin
    case(present_state)
    s0: next_state = s1;
    s1: next_state = s2;
    s2: next_state = s3;
    s3: next_state = s0;
    default: next_state = s0;
    endcase
    end
    
    always@(*)
    begin
    case(present_state)
    
    s0:
    begin
    ns_light = GREEN;
    ew_light = RED;
    end
    
    s1:
    begin
    ns_light = YELLOW;
    ew_light = RED;
    end
    
    s2:
    begin
    ns_light = RED;
    ew_light = GREEN;
    end
    
    s3:
    begin
    ns_light = RED;
    ew_light = YELLOW;
    end
    
    default:
    begin
    ns_light = RED;
    ew_light = RED;
    end
    
    endcase
    end
endmodule
