`timescale 1ns/1ps

module ring_oscillator(output reg out);

initial begin
    out = 0;
end

always begin
    #5 out = ~out;
end

endmodule