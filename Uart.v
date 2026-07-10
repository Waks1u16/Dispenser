`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.06.2026 18:43:11
// Design Name: 
// Module Name: Uart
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
// Moduł UART implementuje magistrale która wyświetla użytkownikowi błędy zapisane w FIFO
// 
//////////////////////////////////////////////////////////////////////////////////


module Uart(
    input tx_start, clk, rst,
    input [7:0] data_in,
    output reg tx_busy,
    output reg data_out
    );
    reg [3:0] count;
    reg [4:0] baud_tick;
    reg [13:0] counter;
    reg [2:0] numer_stanu;
    localparam IDLE = 2'b00;
    localparam START = 2'b01;
    localparam DATA = 2'b10;
    localparam TX_END = 2'b11;
    always @(posedge clk) begin
    
    if (rst)begin
        data_out <= 0;
        counter <= 0;
        numer_stanu <= IDLE;
        tx_busy <= 0;
    end else begin
        if (counter < 14'd10416) begin
            counter<=counter + 1;
            baud_tick <= 0;
        end else begin
            counter <= 0;
            baud_tick <=  1;
        end    
    case(numer_stanu)
    
    IDLE: begin
    
    data_out <= 1;
    
    if (tx_start)begin
    tx_busy <= 1;
    numer_stanu <=START;
    end
    end
    START: begin
        if(baud_tick == 1)begin
        data_out <= 0;
        count <= 0;
        numer_stanu <= DATA;
        end
    end
    DATA: begin
        if (baud_tick) begin
            data_out <= data_in[count];
            count <= count + 1;
            if(count == 8) begin
                numer_stanu <= TX_END;
            end
        end
   end
   TX_END: begin
       if(baud_tick)begin
       data_out <= 1;
       numer_stanu <= IDLE;
       tx_busy <= 0;
       end 
    end
    endcase    
    end
    end               
endmodule
