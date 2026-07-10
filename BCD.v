`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.06.2026 15:29:42
// Design Name: 
// Module Name: BCD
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
// Głównym zadaniem licznika jest przekazanie sygnalu do FSM w momencie osiagniecia zadanego czasu który można tu ustawic
//////////////////////////////////////////////////////////////////////////////////


module BCD(
    input clk, rst, en,
    output reg [3:0] jednosci, dziesiatki,
    output reg time_reached
    );
    reg tick;
    reg [27:0] count;
    
    always @(posedge clk)begin
        if (rst) begin
            jednosci <= 0;
            dziesiatki <= 0;
            count <= 0;
            tick <= 0;
            time_reached <= 0;
        end else begin
            if (en)begin   
                if( count<49999999) begin
                        count <= count + 1;
                        tick <= 0;
                end else begin
                        tick <= 1;
                        count <= 0;
                end 
                
                if (tick)begin
                    if (jednosci == 4'd5 && dziesiatki == 4'd1)begin   // Tu zmienia sie zadany czas 
                        time_reached <= 1;
                    end
                    if (dziesiatki == 9 && jednosci == 9) begin  // Pilnowanie by licznik sie nie przekrecil
                        dziesiatki <= 0;
                        jednosci <= 0;
                    end
                    else if (dziesiatki<10)begin
                        if (jednosci < 9) begin
                            jednosci <= jednosci + 1;
                        end else begin
                            jednosci <= 0;
                            dziesiatki <= dziesiatki + 1;
                        end            
                    end            
                end                
            end else begin
                jednosci <= 0;
                dziesiatki <= 0;
                count <= 0;
                tick <= 0;
                time_reached <= 0;
            end
        end 
    end    
endmodule
