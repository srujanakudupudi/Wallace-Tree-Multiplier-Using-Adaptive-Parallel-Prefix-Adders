`timescale 1ns / 1ps

// 8-bit Carry Save Adder
module csa_8bit(
    input wire [7:0] A, B, C,
    output wire [7:0] Sum,
    output wire [7:0] Carry
);

    wire [7:0] s, c;

    assign s = A ^ B ^ C;
    assign c = (A & B) | (B & C) | (A & C);

    assign Sum = s;
    assign Carry = {c[6:0], 1'b0};

endmodule


// 8-bit Kogge-Stone Parallel Prefix Adder
module kogge_stone_8bit(
    input wire [7:0] A, B,
    output wire [7:0] Sum
);

    wire [7:0] p0, g0;
    wire [7:0] p1, g1;
    wire [7:0] p2, g2;
    wire [7:0] p3, g3;
    wire [7:0] carry;

    assign p0 = A ^ B;
    assign g0 = A & B;

    genvar i;
    generate

        for (i = 0; i < 8; i = i + 1) begin
            if (i >= 1) begin
                assign g1[i] = g0[i] | (p0[i] & g0[i-1]);
                assign p1[i] = p0[i] & p0[i-1];
            end else begin
                assign g1[i] = g0[i];
                assign p1[i] = p0[i];
            end
        end

        for (i = 0; i < 8; i = i + 1) begin
            if (i >= 2) begin
                assign g2[i] = g1[i] | (p1[i] & g1[i-2]);
                assign p2[i] = p1[i] & p1[i-2];
            end else begin
                assign g2[i] = g1[i];
                assign p2[i] = p1[i];
            end
        end

        for (i = 0; i < 8; i = i + 1) begin
            if (i >= 4) begin
                assign g3[i] = g2[i] | (p2[i] & g2[i-4]);
                assign p3[i] = p2[i] & p2[i-4];
            end else begin
                assign g3[i] = g2[i];
                assign p3[i] = p2[i];
            end
        end

    endgenerate

    assign carry[0] = 1'b0;
    assign carry[7:1] = g3[6:0];

    assign Sum = p0 ^ carry;

endmodule


// 4x4 Wallace Tree Multiplier
module wallace_multiplier(
    input wire [3:0] A, B,
    output wire [7:0] Product
);

    wire [3:0] pp [0:3];

    // Partial Product Generation
    genvar j;
    generate
        for (j = 0; j < 4; j = j + 1) begin
            assign pp[j] = A & {4{B[j]}};
        end
    endgenerate

    // Partial Product Alignment
    wire [7:0] row0, row1, row2, row3;

    assign row0 = {4'b0000, pp[0]};
    assign row1 = {3'b000, pp[1], 1'b0};
    assign row2 = {2'b00, pp[2], 2'b00};
    assign row3 = {1'b0, pp[3], 3'b000};

    // Wallace Tree Compression Stage 1
    wire [7:0] sum1, carry1;

    csa_8bit CSA1(
        .A(row0),
        .B(row1),
        .C(row2),
        .Sum(sum1),
        .Carry(carry1)
    );

    // Wallace Tree Compression Stage 2
    wire [7:0] sum2, carry2;

    csa_8bit CSA2(
        .A(sum1),
        .B(carry1),
        .C(row3),
        .Sum(sum2),
        .Carry(carry2)
    );

    // Final Addition
    kogge_stone_8bit KSA(
        .A(sum2),
        .B(carry2),
        .Sum(Product)
    );

endmodule
