
module traffic_controller_tb;

reg clk;
reg reset;

wire [2:0] north, south, east, west;

traffic_controller uut(
    .clk(clk),
    .reset(reset),
    .north(north),
    .south(south),
    .east(east),
    .west(west)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test sequence
initial begin
    reset = 1;
    #10;

    reset = 0;

    #500;

    $finish;
end

initial begin
    $monitor("Time=%0t N=%b S=%b E=%b W=%b",
             $time, north, south, east, west);
end

endmodule
