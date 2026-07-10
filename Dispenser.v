`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.06.2026 21:51:20
// Design Name: 
// Module Name: Dispenser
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


module Dispencer(
    input clk,
    input rst, 
    input bit_in,         // Cyfrowy włącznik
    input error_pulse,    // Przycisk/czujnik awarii
    input print_report,   // Przycisk wysyłania raportu do komputera
    output dispenser_valve, // Otworz zawor
    output tx_out,        // Wyjście danych UART
    output tx_busy        // Dioda zajętości UART
    );


    wire timeout;
    wire open_valve;
    
    wire fifo_empty;
    wire fifo_full;
    wire [7:0] fifo_data;

    FSM_Dispenser modul_sterownika(
    .CLK(clk),
    .RST(rst),
    .bit_in(bit_in),
    .stop_pour(timeout | error_pulse),
    .open_valve(otworz_zawor)
    );
    
    BCD licznik(
    .clk(clk),
    .rst(rst),
    .en(otworz_zawor),
    .jednosci(),
    .dziesiatki(),
    .time_reached(timeout)
    );
    FIFO rejestr_bledu(
    .clk(clk),
    .rst(rst),
    .data_in(8'b11100001), // kod awarii (mozna zmienic)
    .read_en(print_report && !tx_busy && !fifo_empty),
    .write_en(error_pulse && !fifo_full), // zapisany zostaje wyżej zadeklarowany błąd kiedy wystawiony zostaje error_pulse
    .full(fifo_full),
    .empty(fifo_empty)
    );
    
    Uart nadajnik(
    .clk(clk),
    .rst(rst),
    .tx_start(print_report && !fifo_empty),
    .data_in(fifo_data),
    .tx_busy(tx_busy),
    .data_out(tx_out)
    );
    
    assign dispenser_valve = open_valve;
endmodule
