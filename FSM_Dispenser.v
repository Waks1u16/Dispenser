`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.06.2026 12:57:33
// Design Name: 
// Module Name: FSM_Dispenser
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
// Założenie jest takie, że input bit_in to sygnał cyfrowy nadany przez jakieś urządzenie aby ominąć drganie styków
// W przypadku fizycznego przycisku należałoby dodać debouncing
// Sygnal stop_pour pochodzi z licznika BCD który w momencie wystawienia 1 na open_valve zaczyna odliczac 15s i wystawia 1 na stop_pour
//////////////////////////////////////////////////////////////////////////////////


module FSM_Dispenser(
    input CLK,
    input RST,
    input bit_in,
    input stop_pour,
    output open_valve 
);

    reg [1:0] stan;
    localparam standby = 2'b00;
    localparam pour = 2'b01; 

    assign open_valve = (stan == pour);

    always @(posedge CLK) begin
        if (RST) begin
            stan <= standby;
        end else begin
            case(stan)
            
                standby: begin
                    if (bit_in) begin
                        stan <= pour;
                    end
                end
                
                pour: begin
                    if (stop_pour) begin
                        stan <= standby;   
                    end
                end 
                default: begin
                    stan <= standby;
                end
                
            endcase
        end            
    end
    
endmodule
