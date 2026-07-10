`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.06.2026 13:30:46
// Design Name: 
// Module Name: FIFO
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
// Rejestr został stworzony do wychwytywania błędów i wysyłania ich do użytkownika przez UART
// Dane w rejestrze są 8 bitowe więc by nie przesuwać wszystkich przy kazdej zmianie stworzone sa wskaźniki by wychwytywać ich realna kolejność a nie te według której leża w FIFO
//////////////////////////////////////////////////////////////////////////////////


module FIFO(
    input CLK,
    input RST,
    input [7:0] data_in,
    input read_en,
    input write_en,
    output reg [7:0] data_out,
    output full,
    output empty
);

    reg [7:0] dane [7:0];
    
    reg [2:0] ptr_write;
    reg [2:0] ptr_read;
    reg [3:0] count;

    assign full = (count == 4'd8);
    assign empty = (count == 4'd0);

    always @(posedge CLK) begin
        if (RST) begin 
            data_out <= 0;
            ptr_read <= 0;
            ptr_write <= 0;
            count <= 0;
        end else begin
            
            if (read_en && !empty) begin
                data_out <= dane[ptr_read];
                ptr_read <= ptr_read + 1;            
            end
            
            if (write_en && !full) begin
                dane[ptr_write] <= data_in;
                ptr_write <= ptr_write + 1;
            end
            
            if ((write_en && !full) && (read_en && !empty)) begin
                count <= count; 
            end else if (write_en && !full) begin
                count <= count + 1;
            end else if (read_en && !empty) begin
                count <= count - 1;
            end
            
        end
    end
endmodule
