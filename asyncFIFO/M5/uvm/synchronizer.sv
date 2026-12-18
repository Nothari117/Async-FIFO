
// 2-FF Synchronizer Design Module
module sync_2ff#(parameter ADDR_SIZE = 4) (
    input  logic clk,       // destination clock domain
    input  logic rst_n,     // active-low reset
    input logic [ADDR_SIZE:0] async_in,  // asynchronous input signal
    output logic [ADDR_SIZE:0] sync_out   // synchronized output
);

    logic sync_ff1, sync_ff2;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sync_ff1 <= 1'b0;
            sync_ff2 <= 1'b0;
        end else begin
            sync_ff1 <= async_in;
            sync_ff2 <= sync_ff1;
        end
    end

    assign sync_out = sync_ff2;

endmodule
