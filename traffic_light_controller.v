`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.05.2026 21:17:08
// Design Name: 
// Module Name: traffic_light_controller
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


module traffic_light(
    input clk,
    input reset,
    output reg [2:0] light
);

// State Encoding
parameter RED    = 3'b100;
parameter YELLOW = 3'b010;
parameter GREEN  = 3'b001;

reg [1:0] state;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        state <= 2'b00;
    end
    else
    begin
        case(state)

            2'b00: state <= 2'b01; // RED -> GREEN
            2'b01: state <= 2'b10; // GREEN -> YELLOW
            2'b10: state <= 2'b00; // YELLOW -> RED

            default: state <= 2'b00;

        endcase
    end
end

// Output Logic
always @(*)
begin
    case(state)

        2'b00: light = RED;
        2'b01: light = GREEN;
        2'b10: light = YELLOW;

        default: light = RED;

    endcase
end

endmodule
