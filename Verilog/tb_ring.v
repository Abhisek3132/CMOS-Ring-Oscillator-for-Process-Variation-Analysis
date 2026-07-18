`timescale 1ns/1ps

module tb_ring;

wire out;

ring_oscillator uut(
    .out(out)
);

initial begin
    $display("Ring Oscillator Simulation Started");
    $monitor("Time=%0t Output=%b", $time, out);

    #500;
    $finish;
end

endmodule