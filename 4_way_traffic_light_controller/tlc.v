
module traffic_controller(
    input clk,
    input reset,
    output reg [2:0] north,
    output reg [2:0] south,
    output reg [2:0] east,
    output reg [2:0] west
);

parameter S0 = 2'b00,
          S1 = 2'b01,
          S2 = 2'b10,
          S3 = 2'b11;

reg [1:0] state;
reg [3:0] count;

// Light encoding: 100 = Red
//                 010 = Yellow
//                 001 = Green

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        state <= S0;
        count <= 0;
    end
    else
    begin
        if(count == 9)
        begin
            count <= 0;
            state <= state + 1'b1;
        end
        else
            count <= count + 1'b1;
    end
end

always @(*)
begin
    north = 3'b100;
    south = 3'b100;
    east  = 3'b100;
    west  = 3'b100;

    case(state)

        S0: begin
            north = 3'b001;
            south = 3'b001;
        end

        S1: begin
            north = 3'b010;
            south = 3'b010;
        end

        S2: begin
            east = 3'b001;
            west = 3'b001;
        end

        S3: begin
            east = 3'b010;
            west = 3'b010;
        end

        default: begin
            north = 3'b100;
            south = 3'b100;
            east = 3'b100;
            west = 3'b100;
        end

    endcase
end

endmodule
