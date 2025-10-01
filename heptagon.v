// DIC LAB4 - Sorting the Areas of Heptagons

`timescale lns/lps

module heptagon(

input         clk,   //Clock signal
input         reset, //Asynchronous active-high reset
input  [9:0]  X,     //X-coordinate input (unsigned)
input  [9:0]  Y,     //Y-coordinate input (unsigned)
output        valid, //Output valid signal
output [2:0]  Index, //Sorted heptagon index output
output [18:0] Area   //Sorted heptagon area output
);

reg [9:0] coorXl [0:6];
reg [9:0] coorYl [0:6];
reg [9:0] coorX2 [0:6];
reg [9:0] coorY2 [0:6];
reg [9:0] coorX3 [0:6];
reg [9:0] coorY3 [0:6];
reg [9:0] coorX4 [0:6];
reg [9:0] coorY4 [0:6];
reg [9:0] CoorX5 [0:6];
reg [9:0] CoorY5 [0:6];

reg [1:0] current_state, next_state;
reg [1:0] reset_count;
reg [5:0] input_count;
reg [2:0] idx;

reg signed [20:0] cp1_1;  //1023*1023
reg signed [20:0] cp1_2;
reg signed [20:0] cp1_3;
reg signed [20:0] cp1_4;
reg signed [20:0] cp1_5;
	
reg signed [20:0] cp2_1;  //1023*1023
reg signed [20:0] cp2_2;
reg signed [20:0] cp2_3;
reg signed [20:0] cp2_4;
reg signed [20:0] cp2_5;

reg signed [20:0] cp3_1;  //1023*1023
reg signed [20:0] cp3_2;
reg signed [20:0] cp3_3;
reg signed [20:0] cp3_4;
reg signed [20:0] cp3_5;

reg signed [20:0] cp4_1;  //1023*1023
reg signed [20:0] cp4_2;
reg signed [20:0] cp4_3;
reg signed [20:0] cp4_4;
reg signed [20:0] cp4_5;

reg signed [20:0] cp5_1;  //1023*1023
reg signed [20:0] cp5_2;
reg signed [20:0] cp5_3;
reg signed [20:0] cp5_4;
reg signed [20:0] cp5_5;

reg [4:0] order_countl;
reg [4:0] order_count2;
reg [4:0] order_count3;
reg [4:0] order_count4;
reg [4:0] order_count5;
reg [3:0] sort_count;

reg [50:0] shoelace [0:4]; // avoid overflow
reg [18:0] sorting [0:4];
reg [2:0] shoe_idx [0:4];
reg [2:0] output_count;
reg valid_reg;
reg [2:0] index_reg;
reg [18:0] area_reg;

parameter IDLE = 2'b00, INPUT = 2'b01, COMPUTE = 2'bl0, OUTPUT = 2'bll;

assign valid = valid_reg;
assign Index = index_reg;
assign Area = area_reg;

// next state
always@(*)begin
    case (current_state)
    IDLE : next_state = (reset == 1'd0) ? INPUT : IDLE;
    INPUT : next_state = (input_count == 6'd34) ? COMPUTE : INPUT;
    COMPUTE : next_state = (sort_count > 4'd10) ? OUTPUT : COMPUTE;
    OUTPUT : next_state = (output_count = 3'd4) ? IDLE : OUTPUT;
    default : next_state = IDLE;
    endcase
end

always®(posedge clk or posedge reset)begin
    if (reset)
        current_state <= IDLE;
    else
        current_state <= next_state;
end

// IDLE

// INPUT /////////////////////////////////////////////////////////////////////////
always@(posedge clk or posedge reset)begin
    if (reset)
        input_count <= 6'd0;
    else if (input_count != 6'd34)
        input_count <= input_count + 6'dl;
end

always@(posedge clk or posedge reset)begin
    if (reset)
        idx <= 3'd0;
    else if (idx == 3'd6)
        idx <= 3'd0;
    else
        idx <= idx + 3'dl;
end

always@(posedge clk or posedge reset)begin
    if (reset)begin
        coorX1[0] <= 10'd0;
        coorX1[1] <= 10'd0;
        coorX1[2] <= 10'd0;
        coorX1[3] <= 10'd0;
        coorX1[4] <= 10'd0;
        coorX1[5] <= 10'd0;
        coorX1[6] <= 10'd0;
    end
	else if ((next_state == INPUT || current_state == INPUT) && input_count < 6'd7)
		coorX1[idx] <= X;
	else if (input_count > 6'd6 && cp1_1[20] == 1'b1 && (order_count1 == 5'd1 || order_count1 == 5'd11 || order_count1 == 5'd19 || order_count1 == 5'd25 || order_count1 == 5'd29))begin
		coorX1[1] <= coorX1[2];
		coorX1[2] <= coorX1[1];
	end
	else if (input_count > 6'd6 && cp1_2[20] == 1'b1 && (order_count1 == 5'd3 || order_count1 == 5'd13 || order_count1 == 5'd21 || order_count1 == 5'd27))begin
		coorX1[2] <= coorX1[3];
		coorX1[3] <= coorX1[2];
	end
	else if (input_count > 6'd6 && cp1_3[20] == 1'b1 && (order_count1 == 5'd5 || order_count1 == 5'd15 || order_count1 == 5'd23))begin
		coorX1[3] <= coorX1[4];
		coorX1[4] <= coorX1[3];
	end
	else if (input_count > 6'd6 && cp1_4[20] == 1'b1 && (order_count1 == 5'd7 || order_count1 == 5'd17))begin
		coorX1[4] <= coorX1[5];
		coorX1[5] <= coorX1[4];
	end
	else if (input_count > 6'd6 && cp1_5[20] == 1'b1 && order_count1 == 5'd9)begin
		coorX1[5] <= coorX1[6];
		coorX1[6] <= coorX1[5];
	end
end

always@(posedge clk or posedge reset)begin
    if (reset)begin
        coorY1[0] <= 10'd0;
        coorY1[1] <= 10'd0;
        coorY1[2] <= 10'd0;
        coorY1[3] <= 10'd0;
        coorY1[4] <= 10'd0;
        coorY1[5] <= 10'd0;
        coorY1[6] <= 10'd0;
    end
	else if ((next_state == INPUT || current_state == INPUT) && input_count < 6'd7)
		coorY1[idx] <= Y;
	else if (input_count > 6'd6 && cp1_1[20] == 1'b1 && (order_count1 == 5'd1 || order_count1 == 5'd11 || order_count1 == 5'd19 || order_count1 == 5'd25 || order_count1 == 5'd29))begin
		coorY1[1] <= coorY1[2];
		coorY1[2] <= coorY1[1];
	end
	else if (input_count > 6'd6 && cp1_2[20] == 1'b1 && (order_count1 == 5'd3 || order_count1 == 5'd13 || order_count1 == 5'd21 || order_count1 == 5'd27))begin
		coorY1[2] <= coorY1[3];
		coorY1[3] <= coorY1[2];
	end
	else if (input_count > 6'd6 && cp1_3[20] == 1'b1 && (order_count1 == 5'd5 || order_count1 == 5'd15 || order_count1 == 5'd23))begin
		coorY1[3] <= coorY1[4];
		coorY1[4] <= coorY1[3];
	end
	else if (input_count > 6'd6 && cp1_4[20] == 1'b1 && (order_count1 == 5'd7 || order_count1 == 5'd17))begin
		coorY1[4] <= coorY1[5];
		coorY1[5] <= coorY1[4];
	end
	else if (input_count > 6'd6 && cp1_5[20] == 1'b1 && order_count1 == 5'd9)begin
		coorY1[5] <= coorY1[6];
		coorY1[6] <= coorY1[5];
	end
end

always@(posedge clk or posedge reset)begin
    if (reset)begin
        coorX2[0] <= 10'd0;
        coorX2[1] <= 10'd0;
        coorX2[2] <= 10'd0;
        coorX2[3] <= 10'd0;
        coorX2[4] <= 10'd0;
        coorX2[5] <= 10'd0;
        coorX2[6] <= 10'd0;
    end
	else if (current_state == INPUT && input_count > 6'd6 && input_count < 6'd14)
		coorX2[idx] <= X;
	else if (input_count > 6'd13 && cp2_1[20] == 1'b1 && (order_count2 == 5'd1 || order_count2 == 5'd11 || order_count2 == 5'd19 || order_count2 == 5'd25 || order_count2 == 5'd29))begin
		coorX2[1] <= coorX2[2];
		coorX2[2] <= coorX2[1];
	end
	else if (input_count > 6'd13 && cp2_2[20] == 1'b1 && (order_count2 == 5'd3 || order_count2 == 5'd13 || order_count2 == 5'd21 || order_count2 == 5'd27))begin
		coorX2[2] <= coorX2[3];
		coorX2[3] <= coorX2[2];
	end
	else if (input_count > 6'd13 && cp2_3[20] == 1'b1 && (order_count2 == 5'd5 || order_count2 == 5'd15 || order_count2 == 5'd23))begin
		coorX2[3] <= coorX2[4];
		coorX2[4] <= coorX2[3];
	end
	else if (input_count > 6'd13 && cp2_4[20] == 1'b1 && (order_count2 == 5'd7 || order_count2 == 5'd17))begin
		coorX2[4] <= coorX2[5];
		coorX2[5] <= coorX2[4];
	end
	else if (input_count > 6'd13 && cp2_5[20] == 1'b1 && order_count2 == 5'd9)begin
		coorX2[5] <= coorX2[6];
		coorX2[6] <= coorX2[5];
	end
end

always@(posedge clk or posedge reset)begin
    if (reset)begin
        coorY2[0] <= 10'd0;
        coorY2[1] <= 10'd0;
        coorY2[2] <= 10'd0;
        coorY2[3] <= 10'd0;
        coorY2[4] <= 10'd0;
        coorY2[5] <= 10'd0;
        coorY2[6] <= 10'd0;
    end
	else if (current_state == INPUT && input_count > 6'd6 && input_count < 6'd14)
		coorY2[idx] <= Y;
	else if (input_count > 6'd13 && cp2_1[20] == 1'b1 && (order_count2 == 5'd1 || order_count2 == 5'd11 || order_count2 == 5'd19 || order_count2 == 5'd25 || order_count2 == 5'd29))begin
		coorY2[1] <= coorY2[2];
		coorY2[2] <= coorY2[1];
	end
	else if (input_count > 6'd13 && cp2_2[20] == 1'b1 && (order_count2 == 5'd3 || order_count2 == 5'd13 || order_count2 == 5'd21 || order_count2 == 5'd27))begin
		coorY2[2] <= coorY2[3];
		coorY2[3] <= coorY2[2];
	end
	else if (input_count > 6'd13 && cp2_3[20] == 1'b1 && (order_count2 == 5'd5 || order_count2 == 5'd15 || order_count2 == 5'd23))begin
		coorY2[3] <= coorY2[4];
		coorY2[4] <= coorY2[3];
	end
	else if (input_count > 6'd13 && cp2_4[20] == 1'b1 && (order_count2 == 5'd7 || order_count2 == 5'd17))begin
		coorY2[4] <= coorY2[5];
		coorY2[5] <= coorY2[4];
	end
	else if (input_count > 6'd13 && cp2_5[20] == 1'b1 && order_count2 == 5'd9)begin
		coorY2[5] <= coorY2[6];
		coorY2[6] <= coorY2[5];
	end
end

always@(posedge clk or posedge reset)begin
    if (reset)begin
        coorX3[0] <= 10'd0;
        coorX3[1] <= 10'd0;
        coorX3[2] <= 10'd0;
        coorX3[3] <= 10'd0;
        coorX3[4] <= 10'd0;
        coorX3[5] <= 10'd0;
        coorX3[6] <= 10'd0;
    end
	else if (current_state == INPUT && input_count > 6'd13 && input_count < 6'd21)
		coorX3[idx] <= X;
	else if (input_count > 6'd20 && cp3_1[20] == 1'b1 && (order_count3 == 5'd1 || order_count3 == 5'd11 || order_count3 == 5'd19 || order_count3 == 5'd25 || order_count3 == 5'd29))begin
		coorX3[1] <= coorX3[2];
		coorX3[2] <= coorX3[1];
	end
	else if (input_count > 6'd20 && cp3_2[20] == 1'b1 && (order_count3 == 5'd3 || order_count3 == 5'd13 || order_count3 == 5'd21 || order_count3 == 5'd27))begin
		coorX3[2] <= coorX3[3];
		coorX3[3] <= coorX3[2];
	end
	else if (input_count > 6'd20 && cp3_3[20] == 1'b1 && (order_count3 == 5'd5 || order_count3 == 5'd15 || order_count3 == 5'd23))begin
		coorX3[3] <= coorX3[4];
		coorX3[4] <= coorX3[3];
	end
	else if (input_count > 6'd20 && cp3_4[20] == 1'b1 && (order_count3 == 5'd7 || order_count3 == 5'd17))begin
		coorX3[4] <= coorX3[5];
		coorX3[5] <= coorX3[4];
	end
	else if (input_count > 6'd20 && cp3_5[20] == 1'b1 && order_count3 == 5'd9)begin
		coorX3[5] <= coorX3[6];
		coorX3[6] <= coorX3[5];
	end
end

always@(posedge clk or posedge reset)begin
    if (reset)begin
        coorY3[0] <= 10'd0;
        coorY3[1] <= 10'd0;
        coorY3[2] <= 10'd0;
        coorY3[3] <= 10'd0;
        coorY3[4] <= 10'd0;
        coorY3[5] <= 10'd0;
        coorY3[6] <= 10'd0;
    end
	else if (current_state == INPUT && input_count > 6'd13 && input_count < 6'd21)
		coorY3[idx] <= Y;
	else if (input_count > 6'd20 && cp3_1[20] == 1'b1 && (order_count3 == 5'd1 || order_count3 == 5'd11 || order_count3 == 5'd19 || order_count3 == 5'd25 || order_count3 == 5'd29))begin
		coorY3[1] <= coorY3[2];
		coorY3[2] <= coorY3[1];
	end
	else if (input_count > 6'd20 && cp3_2[20] == 1'b1 && (order_count3 == 5'd3 || order_count3 == 5'd13 || order_count3 == 5'd21 || order_count3 == 5'd27))begin
		coorY3[2] <= coorY3[3];
		coorY3[3] <= coorY3[2];
	end
	else if (input_count > 6'd20 && cp3_3[20] == 1'b1 && (order_count3 == 5'd5 || order_count3 == 5'd15 || order_count3 == 5'd23))begin
		coorY3[3] <= coorY3[4];
		coorY3[4] <= coorY3[3];
	end
	else if (input_count > 6'd20 && cp3_4[20] == 1'b1 && (order_count3 == 5'd7 || order_count3 == 5'd17))begin
		coorY3[4] <= coorY3[5];
		coorY3[5] <= coorY3[4];
	end
	else if (input_count > 6'd20 && cp3_5[20] == 1'b1 && order_count3 == 5'd9)begin
		coorY3[5] <= coorY3[6];
		coorY3[6] <= coorY3[5];
	end
end

always@(posedge clk or posedge reset)begin
    if (reset)begin
        coorX4[0] <= 10'd0;
        coorX4[1] <= 10'd0;
        coorX4[2] <= 10'd0;
        coorX4[3] <= 10'd0;
        coorX4[4] <= 10'd0;
        coorX4[5] <= 10'd0;
        coorX4[6] <= 10'd0;
    end
	else if (current_state == INPUT && input_count > 6'd13 && input_count < 6'd21)
		coorX4[idx] <= X;
	else if (input_count > 6'd20 && cp4_1[20] == 1'b1 && (order_count4 == 5'd1 || order_count4 == 5'd11 || order_count4 == 5'd19 || order_count4 == 5'd25 || order_count4 == 5'd29))begin
		coorX4[1] <= coorX4[2];
		coorX4[2] <= coorX4[1];
	end
	else if (input_count > 6'd20 && cp4_2[20] == 1'b1 && (order_count4 == 5'd3 || order_count4 == 5'd13 || order_count4 == 5'd21 || order_count4 == 5'd27))begin
		coorX4[2] <= coorX4[3];
		coorX4[3] <= coorX4[2];
	end
	else if (input_count > 6'd20 && cp4_3[20] == 1'b1 && (order_count4 == 5'd5 || order_count4 == 5'd15 || order_count4 == 5'd23))begin
		coorX4[3] <= coorX4[4];
		coorX4[4] <= coorX4[3];
	end
	else if (input_count > 6'd20 && cp4_4[20] == 1'b1 && (order_count4 == 5'd7 || order_count4 == 5'd17))begin
		coorX4[4] <= coorX4[5];
		coorX4[5] <= coorX4[4];
	end
	else if (input_count > 6'd20 && cp4_5[20] == 1'b1 && order_count4 == 5'd9)begin
		coorX4[5] <= coorX4[6];
		coorX4[6] <= coorX4[5];
	end
end

always@(posedge clk or posedge reset)begin
    if (reset)begin
        coorY4[0] <= 10'd0;
        coorY4[1] <= 10'd0;
        coorY4[2] <= 10'd0;
        coorY4[3] <= 10'd0;
        coorY4[4] <= 10'd0;
        coorY4[5] <= 10'd0;
        coorY4[6] <= 10'd0;
    end
	else if (current_state == INPUT && input_count > 6'd20 && input_count < 6'd28)
		coorY4[idx] <= Y;
	else if (input_count > 6'd27 && cp4_1[20] == 1'b1 && (order_count4 == 5'd1 || order_count4 == 5'd11 || order_count4 == 5'd19 || order_count4 == 5'd25 || order_count4 == 5'd29))begin
		coorY4[1] <= coorY4[2];
		coorY4[2] <= coorY4[1];
	end
	else if (input_count > 6'd27 && cp4_2[20] == 1'b1 && (order_count4 == 5'd3 || order_count4 == 5'd13 || order_count4 == 5'd21 || order_count4 == 5'd27))begin
		coorY4[2] <= coorY4[3];
		coorY4[3] <= coorY4[2];
	end
	else if (input_count > 6'd27 && cp4_3[20] == 1'b1 && (order_count4 == 5'd5 || order_count4 == 5'd15 || order_count4 == 5'd23))begin
		coorY4[3] <= coorY4[4];
		coorY4[4] <= coorY4[3];
	end
	else if (input_count > 6'd27 && cp4_4[20] == 1'b1 && (order_count4 == 5'd7 || order_count4 == 5'd17))begin
		coorY4[4] <= coorY4[5];
		coorY4[5] <= coorY4[4];
	end
	else if (input_count > 6'd27 && cp4_5[20] == 1'b1 && order_count4 == 5'd9)begin
		coorY4[5] <= coorY4[6];
		coorY4[6] <= coorY4[5];
	end
end

always@(posedge clk or posedge reset)begin
    if (reset)begin
        coorX5[0] <= 10'd0;
        coorX5[1] <= 10'd0;
        coorX5[2] <= 10'd0;
        coorX5[3] <= 10'd0;
        coorX5[4] <= 10'd0;
        coorX5[5] <= 10'd0;
        coorX5[6] <= 10'd0;
    end
	else if (current_state == INPUT && input_count > 6'd27 && input_count < 6'd35)
		coorX5[idx] <= X;
	else if (input_count > 6'd34 && cp5_1[20] == 1'b1 && (order_count5 == 5'd1 || order_count5 == 5'd11 || order_count5 == 5'd19 || order_count5 == 5'd25 || order_count5 == 5'd29))begin
		coorX5[1] <= coorX5[2];
		coorX5[2] <= coorX5[1];
	end
	else if (input_count > 6'd34 && cp5_2[20] == 1'b1 && (order_count5 == 5'd3 || order_count5 == 5'd13 || order_count5 == 5'd21 || order_count5 == 5'd27))begin
		coorX5[2] <= coorX5[3];
		coorX5[3] <= coorX5[2];
	end
	else if (input_count > 6'd34 && cp5_3[20] == 1'b1 && (order_count5 == 5'd5 || order_count5 == 5'd15 || order_count5 == 5'd23))begin
		coorX5[3] <= coorX5[4];
		coorX5[4] <= coorX5[3];
	end
	else if (input_count > 6'd34 && cp5_4[20] == 1'b1 && (order_count5 == 5'd7 || order_count5 == 5'd17))begin
		coorX5[4] <= coorX5[5];
		coorX5[5] <= coorX5[4];
	end
	else if (input_count > 6'd34 && cp5_5[20] == 1'b1 && order_count5 == 5'd9)begin
		coorX5[5] <= coorX5[6];
		coorX5[6] <= coorX5[5];
	end
end

always@(posedge clk or posedge reset)begin
    if (reset)begin
        coorY5[0] <= 10'd0;
        coorY5[1] <= 10'd0;
        coorY5[2] <= 10'd0;
        coorY5[3] <= 10'd0;
        coorY5[4] <= 10'd0;
        coorY5[5] <= 10'd0;
        coorY5[6] <= 10'd0;
    end
	else if (current_state == INPUT && input_count > 6'd27 && input_count < 6'd35)
		coorY5[idx] <= Y;
	else if (input_count > 6'd34 && cp5_1[20] == 1'b1 && (order_count5 == 5'd1 || order_count5 == 5'd11 || order_count5 == 5'd19 || order_count5 == 5'd25 || order_count5 == 5'd29))begin
		coorY5[1] <= coorY5[2];
		coorY5[2] <= coorY5[1];
	end
	else if (input_count > 6'd34 && cp5_2[20] == 1'b1 && (order_count5 == 5'd3 || order_count5 == 5'd13 || order_count5 == 5'd21 || order_count5 == 5'd27))begin
		coorY5[2] <= coorY5[3];
		coorY5[3] <= coorY5[2];
	end
	else if (input_count > 6'd34 && cp5_3[20] == 1'b1 && (order_count5 == 5'd5 || order_count5 == 5'd15 || order_count5 == 5'd23))begin
		coorY5[3] <= coorY5[4];
		coorY5[4] <= coorY5[3];
	end
	else if (input_count > 6'd34 && cp5_4[20] == 1'b1 && (order_count5 == 5'd7 || order_count5 == 5'd17))begin
		coorY5[4] <= coorY5[5];
		coorY5[5] <= coorY5[4];
	end
	else if (input_count > 6'd34 && cp5_5[20] == 1'b1 && order_count5 == 5'd9)begin
		coorY5[5] <= coorY5[6];
		coorY5[6] <= coorY5[5];
	end
end

// COMPUTE /////////////////////////////////////////////////////////////////////////////////////////////////////////

// coordinates order of heptagon 0-6 /////////////////////////////////////////////////////////

// order count
always@(posedge clk or posedge reset)begin
    if (reset)
        order_count1 <= 5'dO;
    else if (ordercountl == 5'd30)
        order_count1 <= 5'd0;
    else if (inputcount > 6'd6)
        order_count1 <= order_count1 + 5'dl;
end

// cross product
always@(posedge clk or posedge reset)begin
    if (reset)
        cp1_1 <= 21'd0;
    else if (input_count > 6'd6 && order_count1 == 5'd0 || order_count1 == 5'dl0 || order_count1 == 5'dl8 || order_count1 == 5'd24 || order_count1 == 5'd28)
		cp1_1 <= ({1'b0,coorX1[1]}-{1'b0,coorXl[0]})*({1'b0,coorYl[2]}-{1'b0,coorYl[0]})-({1'b0,coorXl[2]}-{1'b0,coorXl[0]})*({1'b0,coorYl[1]}-{1'b0,coorYl[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp1_2 <= 21'd0;
    else if (input_count > 6'd6 && order_countl == 5'd2 || order_countl == 5'dl2 || order_countl == 5'd20 || order_countl == 5'd26)
        cp1_2 <= ({1'b0,coorXl[2]}-{1'b0,coorXl[0]})*({1'b0,coorYl[3]}-{1'b0,coorYl[0]})-({1'b0,coorXl[3]}-{1'b0,coorXl[0]})*({1'b0,coorYl[2]}-{1'b0,coorYl[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp1_3 <= 21'd0;
    else if (input_count > 6'd6 && order_countl == 5'd4 || order_countl == 5'dl4 || order_countl == 5'd22)
        cp1_3 <= ({1'b0,coorXl[3]}-{1'b0,coorXl[0]})*({1'b0,coorYl[4]}-{1'b0,coorYl[0]})-({1'b0,coorXl[4]}-{1'b0,coorXl[0]})*({1'b0,coorYl[3]}-{1'b0,coorYl[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cpl_4 <= 21'd0;
    else if (input_count > 6'd6 && order_countl == 5'd6 || order_countl == 5'dl6)
        cp1_4 <= ({1'b0,coorXl[4]}-{1'b0,coorXl[0]})*({1'b0,coorYl[5]}-{1'b0,coorYl[0]})-({1'b0,coorXl[5]}-{1'b0,coorXl[0]})*({1'b0,coorYl[4]}-{1'b0,coorYl[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp1_5 <= 21'd0;
    else if (input_count > 6'd6 && order_countl == 5'd8)
        cpl_5 <= ({1'b0,coorXl[5]}-{1'b0,coorXl[0]})*({1'b0,coorYl[6]}-{1'b0,coorYl[0]})-({1'b0,coorXl[6]}-{1'b0,coorXl[0]})*({1'b0,coorYl[5]}-{1'b0,coorYl[0]});
end

// coordinates order of heptagon 7-13 /////////////////////////////////////////////////////////

// order count|
always@(posedge clk or posedge reset)begin
    if (reset)
        order_count2 <= 5'd0;
    else if (order_count2 == 5'd30)
        order_count2 <= 5'd0;
    else if (input_count > 6'dl3)
        order_count2 <= order_count2 + 5'dl;
end

// cross product
always@(posedge clk or posedge reset)begin
    if (reset)
        cp2_1 <= 21'd0;
    else if (input_count > 6'd13 && order_count2 == 5'd0 || order_count2 == 5'dl0 || order_count2 == 5'dl8 || order_count2 == 5'd24 || order_count2 == 5'd28)
		cp2_1 <= ({1'b0,coorX2[1]}-{1'b0,coorX2[0]})*({1'b0,coorY2[2]}-{1'b0,coorY2[0]})-({1'b0,coorX2[2]}-{1'b0,coorX2[0]})*({1'b0,coorY2[1]}-{1'b0,coorY2[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp2_2 <= 21'd0;
    else if (input_count > 6'd13 && order_count2 == 5'd2 || order_count2 == 5'dl2 || order_count2 == 5'd20 || order_count2 == 5'd26)
        cp2_2 <= ({1'b0,coorX2[2]}-{1'b0,coorX2[0]})*({1'b0,coorY2[3]}-{1'b0,coorY2[0]})-({1'b0,coorX2[3]}-{1'b0,coorX2[0]})*({1'b0,coorY2[2]}-{1'b0,coorY2[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp2_3 <= 21'd0;
    else if (input_count > 6'd13 && order_count2 == 5'd4 || order_count2 == 5'dl4 || order_count2 == 5'd22)
        cp2_3 <= ({1'b0,coorX2[3]}-{1'b0,coorX2[0]})*({1'b0,coorY2[4]}-{1'b0,coorY2[0]})-({1'b0,coorX2[4]}-{1'b0,coorX2[0]})*({1'b0,coorY2[3]}-{1'b0,coorY2[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp2_4 <= 21'd0;
    else if (input_count > 6'd13 && order_count2 == 5'd6 || order_count2 == 5'dl6)
        cp2_4 <= ({1'b0,coorX2[4]}-{1'b0,coorX2[0]})*({1'b0,coorY2[5]}-{1'b0,coorY2[0]})-({1'b0,coorX2[5]}-{1'b0,coorX2[0]})*({1'b0,coorY2[4]}-{1'b0,coorY2[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp2_5 <= 21'd0;
    else if (input_count > 6'd13 && order_count2 == 5'd8)
        cp2_5 <= ({1'b0,coorX2[5]}-{1'b0,coorX2[0]})*({1'b0,coorY2[6]}-{1'b0,coorY2[0]})-({1'b0,coorX2[6]}-{1'b0,coorX2[0]})*({1'b0,coorY2[5]}-{1'b0,coorY2[0]});
end

// coordinates order of heptagon 14-20 /////////////////////////////////////////////////////////

//order count
always@(posedge clk or posedge reset)begin
    if (reset)
        order_count3 <= 5'd0;
    else if (order_count3 == 5'd30)
        order_count3 <= 5'd0;
    else if (input_count > 6'd20)
        order_count3 <= order_count3 + 5'dl;
end

// cross product
always@(posedge clk or posedge reset)begin
    if (reset)
        cp3_1 <= 21'd0;
    else if (input_count > 6'd20 && order_count3 == 5'd0 || order_count3 == 5'dl0 || order_count3 == 5'dl8 || order_count3 == 5'd24 || order_count3 == 5'd28)
		cp3_1 <= ({1'b0,coorX3[1]}-{1'b0,coorX3[0]})*({1'b0,coorY3[2]}-{1'b0,coorY3[0]})-({1'b0,coorX3[2]}-{1'b0,coorX3[0]})*({1'b0,coorY3[1]}-{1'b0,coorY3[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp3_2 <= 21'd0;
    else if (input_count > 6'd20 && order_count3 == 5'd2 || order_count3 == 5'dl2 || order_count3 == 5'd20 || order_count3 == 5'd26)
        cp3_2 <= ({1'b0,coorX3[2]}-{1'b0,coorX3[0]})*({1'b0,coorY3[3]}-{1'b0,coorY3[0]})-({1'b0,coorX3[3]}-{1'b0,coorX3[0]})*({1'b0,coorY3[2]}-{1'b0,coorY3[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp3_3 <= 21'd0;
    else if (input_count > 6'd20 && order_count3 == 5'd4 || order_count3 == 5'dl4 || order_count3 == 5'd22)
        cp3_3 <= ({1'b0,coorX3[3]}-{1'b0,coorX3[0]})*({1'b0,coorY3[4]}-{1'b0,coorY3[0]})-({1'b0,coorX3[4]}-{1'b0,coorX3[0]})*({1'b0,coorY3[3]}-{1'b0,coorY3[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp3_4 <= 21'd0;
    else if (input_count > 6'd20 && order_count3 == 5'd6 || order_count3 == 5'dl6)
        cp3_4 <= ({1'b0,coorX3[4]}-{1'b0,coorX3[0]})*({1'b0,coorY3[5]}-{1'b0,coorY3[0]})-({1'b0,coorX3[5]}-{1'b0,coorX3[0]})*({1'b0,coorY3[4]}-{1'b0,coorY3[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp3_5 <= 21'd0;
    else if (input_count > 6'd20 && order_count3 == 5'd8)
        cp3_5 <= ({1'b0,coorX3[5]}-{1'b0,coorX3[0]})*({1'b0,coorY3[6]}-{1'b0,coorY3[0]})-({1'b0,coorX3[6]}-{1'b0,coorX3[0]})*({1'b0,coorY3[5]}-{1'b0,coorY3[0]});
end

// coordinates order of heptagon 21-27 /////////////////////////////////////////////////////////

// order count
always@(posedge clk or posedge reset)begin
    if (reset)
        order_count4 <= 5'd0;
    else if (order_count4 == 5'd30)
        order_count4 <= 5'd0;
    else if (input_count > 6'd27)
        order_count4 <= order_count4 + 5'dl;
end

// cross product
always@(posedge clk or posedge reset)begin
    if (reset)
        cp4_1 <= 21'd0;
    else if (input_count > 6'd27 && order_count4 == 5'd0 || order_count4 == 5'dl0 || order_count4 == 5'dl8 || order_count4 == 5'd24 || order_count4 == 5'd28)
		cp4_1 <= ({1'b0,coorX4[1]}-{1'b0,coorX4[0]})*({1'b0,coorY4[2]}-{1'b0,coorY4[0]})-({1'b0,coorX4[2]}-{1'b0,coorX4[0]})*({1'b0,coorY4[1]}-{1'b0,coorY4[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp4_2 <= 21'd0;
    else if (input_count > 6'd27 && order_count4 == 5'd2 || order_count4 == 5'dl2 || order_count4 == 5'd20 || order_count4 == 5'd26)
        cp4_2 <= ({1'b0,coorX4[2]}-{1'b0,coorX4[0]})*({1'b0,coorY4[3]}-{1'b0,coorY4[0]})-({1'b0,coorX4[3]}-{1'b0,coorX4[0]})*({1'b0,coorY4[2]}-{1'b0,coorY4[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp4_3 <= 21'd0;
    else if (input_count > 6'd27 && order_count4 == 5'd4 || order_count4 == 5'dl4 || order_count4 == 5'd22)
        cp4_3 <= ({1'b0,coorX4[3]}-{1'b0,coorX4[0]})*({1'b0,coorY4[4]}-{1'b0,coorY4[0]})-({1'b0,coorX4[4]}-{1'b0,coorX4[0]})*({1'b0,coorY4[3]}-{1'b0,coorY4[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp4_4 <= 21'd0;
    else if (input_count > 6'd27 && order_count4 == 5'd6 || order_count4 == 5'dl6)
        cp4_4 <= ({1'b0,coorX4[4]}-{1'b0,coorX4[0]})*({1'b0,coorY4[5]}-{1'b0,coorY4[0]})-({1'b0,coorX4[5]}-{1'b0,coorX4[0]})*({1'b0,coorY4[4]}-{1'b0,coorY4[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp4_5 <= 21'd0;
    else if (input_count > 6'd27 && order_count4 == 5'd8)
        cp4_5 <= ({1'b0,coorX4[5]}-{1'b0,coorX4[0]})*({1'b0,coorY4[6]}-{1'b0,coorY4[0]})-({1'b0,coorX4[6]}-{1'b0,coorX4[0]})*({1'b0,coorY4[5]}-{1'b0,coorY4[0]});
end

// coordinates order of heptagon 28-34 /////////////////////////////////////////////////////////

//order count
always@(posedge clk or posedge reset)begin
    if (reset)
        order_count5 <= 5'd0;
    else if (order_count5 == 5'd30)
        order_count5 <= 5'd0;
    else if (input_count == 6'd34)
        order_count5 <= order counts + 5'dl;
end

// cross product
always@(posedge clk or posedge reset)begin
    if (reset)
        cp5_1 <= 21'd0;
    else if (input_count == 6'd34 && order_count5 == 5'd0 || order_count5 == 5'dl0 || order_count5 == 5'dl8 || order_count5 == 5'd24 || order_count5 == 5'd28)
		cp5_1 <= ({1'b0,coorX5[1]}-{1'b0,coorX5[0]})*({1'b0,coorY5[2]}-{1'b0,coorY5[0]})-({1'b0,coorX5[2]}-{1'b0,coorX5[0]})*({1'b0,coorY5[1]}-{1'b0,coorY5[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp5_2 <= 21'd0;
    else if (input_count == 6'd34 && order_count5 == 5'd2 || order_count5 == 5'dl2 || order_count5 == 5'd20 || order_count5 == 5'd26)
        cp5_2 <= ({1'b0,coorX5[2]}-{1'b0,coorX5[0]})*({1'b0,coorY5[3]}-{1'b0,coorY5[0]})-({1'b0,coorX5[3]}-{1'b0,coorX5[0]})*({1'b0,coorY5[2]}-{1'b0,coorY5[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp5_3 <= 21'd0;
    else if (input_count == 6'd34 && order_count5 == 5'd4 || order_count5 == 5'dl4 || order_count5 == 5'd22)
        cp5_3 <= ({1'b0,coorX5[3]}-{1'b0,coorX5[0]})*({1'b0,coorY5[4]}-{1'b0,coorY5[0]})-({1'b0,coorX5[4]}-{1'b0,coorX5[0]})*({1'b0,coorY5[3]}-{1'b0,coorY5[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp5_4 <= 21'd0;
    else if (input_count == 6'd34 && order_count5 == 5'd6 || order_count5 == 5'dl6)
        cp5_4 <= ({1'b0,coorX5[4]}-{1'b0,coorX5[0]})*({1'b0,coorY5[5]}-{1'b0,coorY5[0]})-({1'b0,coorX5[5]}-{1'b0,coorX5[0]})*({1'b0,coorY5[4]}-{1'b0,coorY5[0]});
end

always@(posedge clk or posedge reset)begin
    if (reset)
        cp5_5 <= 21'd0;
    else if (input_count == 6'd34 && order_count5 == 5'd8)
        cp5_5 <= ({1'b0,coorX5[5]}-{1'b0,coorX5[0]})*({1'b0,coorY5[6]}-{1'b0,coorY5[0]})-({1'b0,coorX5[6]}-{1'b0,coorX5[0]})*({1'b0,coorY5[5]}-{1'b0,coorY5[0]});
end

//shoelace formula
always@(posedge clk or posedge reset)begin
    if (reset)begin
        shoelace[0] <= 19'd0;
        shoelace[1] <= 19'd0;
        shoelace[2] <= 19'd0;
        shoelace[3] <= 19'd0;
        shoelace[4] <= 19'd0;
    end
    else if (order_countl == 5'd30)begin
        shoelace[0] <= ((coorX1[0]*coorY1[1]+coorX1[1]*coorYl[2]+coorXl[2]*coorYl[3]+coorXl[3]*coorYl[4]+coorXl[4]*coorYl[5]+coorXl[5]*coorYl[6]+coorXl[6]*coorYl[0])
						-(coorYl[0]*coorXl[1]+coorYl[1]*coorXl[2]+coorYl[2]*coorXl[3]+coorYl[3]*coorXl[4]+coorYl[4]*coorXl[5]+coorYl[5]*coorXl[6]+coorYl[6]*coorXl[0])) >> 1;
    end
    else if (order_count2 == 5'd30)begin
        shoelace[1] <= ((coorX2[0]*coorY2[1]+coorX2[1]*coorY2[2]+coorX2[2]*coorY2[3]+coorX2[3]*coorY2[4]+coorX2[4]*coorY2[5]+coorX2[5]*coorY2[6]+coorX2[6]*coorY2[0])
						-(coorY2[0]*coorX2[1]+coorY2[1]*coorX2[2]+coorY2[2]*coorX2[3]+coorY2[3]*coorX2[4]+coorY2[4]*coorX2[5]+coorY2[5]*coorX2[6]+coorY2[6]*coorX2[0])) >> 1;
    end
    else if (order_count3 == 5'd30)begin
        shoelace[2] <= ((coorX3[0]*coorY3[1]+coorX3[1]*coorY3[2]+coorX3[2]*coorY3[3]+coorX3[3]*coorY3[4]+coorX3[4]*coorY3[5]+coorX3[5]*coorY3[6]+coorX3[6]*coorY3[0])
						-(coorY3[0]*coorX3[1]+coorY3[1]*coorX3[2]+coorY3[2]*coorX3[3]+coorY3[3]*coorX3[4]+coorY3[4]*coorX3[5]+coorY3[5]*coorX3[6]+coorY3[6]*coorX3[0])) >> 1;
    end
    else if (order_count4 == 5'd30)begin
        shoelace[3] <= ((coorX4[0]*coorY4[1]+coorX4[1]*coorY4[2]+coorX4[2]*coorY4[3]+coorX4[3]*coorY4[4]+coorX4[4]*coorY4[5]+coorX4[5]*coorY4[6]+coorX4[6]*coorY4[0])
						-(coorY4[0]*coorX4[1]+coorY4[1]*coorX4[2]+coorY4[2]*coorX4[3]+coorY4[3]*coorX4[4]+coorY4[4]*coorX4[5]+coorY4[5]*coorX4[6]+coorY4[6]*coorX4[0])) >> 1;
    end
    else if (order_count5 == 5'd30)begin
        shoelace[4] <= ((coorX5[0]*coorY5[1]+coorX5[1]*coorY5[2]+coorX5[2]*coorY5[3]+coorX5[3]*coorY5[4]+coorX5[4]*coorY5[5]+coorX5[5]*coorY5[6]+coorX5[6]*coorY5[0])
						-(coorY5[0]*coorX5[1]+coorY5[1]*coorX5[2]+coorY5[2]*coorX5[3]+coorY5[3]*coorX5[4]+coorY5[4]*coorX5[5]+coorY5[5]*coorX5[6]+coorY5[6]*coorX5[0])) >> 1;
    end
end

// sorting
always@(posedge clk or posedge reset)begin
    if (reset)
        sort_count <= 4'd0;
    else if (sortcount > 4'dl0)
        sort_count <= sort_count;
    else if (shoelace[4] != 19'd0)
        sort_count <= sort_count + 4'dl;
end

always@(posedge clk or posedge reset)begin
    if (reset)begin
        sorting[0] <= 19'd0;
        sorting[1] <= 19'd0;
        sorting[2] <= 19'd0;
        sorting[3] <= 19'd0;
        sorting[4] <= 19'd0;
    end
    else if (sort_count == 4'd0)begin
        sorting[0] <= shoelace[0];
        sorting[1] <= shoelace[1];
        sorting[2] <= shoelace[2];
        sorting[3] <= shoelace[3];
        sorting[4] <= shoelace[4];
    end
	else if ((sort_count == 4'dl || sort_count == 4'd5 || sort_count == 4'd8 || sort_count = 4'dl0S) &&  sorting[0] < sorting[1])begin
		sorting[0] <= sorting[1];                                                                                                      
		sorting[1] <= sorting[0];                                                                                                      
	end                                                                                                                                
	else if ((sort_count == 4'd2 || sort_count == 4'd6 || sort_count == 4'd9) && sorting[1] < sorting[2])begin                       
		sorting[1] <= sorting[2];                                                                                                      
		sorting[2] <= sorting[1];                                                                                                      
	end                                                                                                                                
	else if ((sort_count == 4'd3 || sort_count == 4'd7) && sorting[2] < sorting[3])begin                                              
		sorting[2] <= sorting[3];
		sorting[3] <= sorting[2];
	end
    else if (sort_count == 4'd4 && sorting[3] < sorting[4])begin
        sorting[3] <= sorting[4];
        sorting[4] <= sorting[3];
    end
end

always@(posedge clk or posedge reset)begin
	if (reset)begin
		shoe_idx[0] <= 3'd1;
		shoe_idx[1] <= 3'd2;
		shoe_idx[2] <= 3'd3;
		shoe_idx[3] <= 3'd4;
		shoe_idx[4] <= 3'd5;
	end
	else if ((sort_count == 4'd1 || sort_count == 4'd5 || sort_count == 4'd8 || sort_count == 4'd10) && sorting[0] < sorting[1])begin
		shoe_idx[0] <= shoe_idx[1];                                                                                                      
		shoe_idx[1] <= shoe_idx[0];                                                                                                      
	end                                                                                                                                
	else if ((sort_count == 4'd2 || sort_count == 4'd6 || sort_count == 4'd9) && sorting[1] < sorting[2])begin                       
		shoe_idx[1] <= shoe_idx[2];                                                                                                      
		shoe_idx[2] <= shoe_idx[1];                                                                                                      
	end                                                                                                                                
	else if ((sort_count == 4'd3 || sort_count == 4'd7) && sorting[2] < sorting[3])begin                                              
		shoe_idx[2] <= shoe_idx[3];
		shoe_idx[3] <= shoe_idx[2];
	end
    else if (sort_count == 4'd4 && sorting[3] < sorting[4])begin
        shoe_idx[3] <= shoe_idx[4];
        shoe_idx[4] <= shoe_idx[3];
    end
end

always@(posedge clk or posedge reset)begin
    if (reset)
        output_count <= 3'd0;
	else if (output_count == 3'd4)
		output_count <= 3'd0;
	else if(current_state == OUTPUT)
		output_count <= output_count + 3'dl;
end

always@{posedge clk or posedge reset)begin
    if (reset)
        valid_reg <= 1'b0;
    else if (current_state == OUTPUT)
        valid_reg <= 1'b1;
    else
        valid_reg <= 1'b0;
end

always@{posedge clk or posedge reset)begin
    if (reset)
        index_reg <= 1'b0;
    else if (current_state == OUTPUT && output_count < 3'd5)
        index_reg <= shoe_idx[output_count];
end

always@(posedge clk or posedge reset)begin
    if (reset)
        area_reg <= 1'b0;
    else if (current_state == OUTPUT && output_count < 3'd5)
        area_reg <= sorting[output_count];
end

endmodule