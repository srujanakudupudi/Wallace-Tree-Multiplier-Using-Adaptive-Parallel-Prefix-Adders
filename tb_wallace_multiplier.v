module tb_wallace_multiplier;
reg [3:0] A, B;
wire [7:0] Product;
reg [7:0] expected;
integer x, y;
integer errors = 0;
// Unit Under Test
wallace_multiplier uut (
.A(A),
.B(B),
.Product(Product)
);
initial begin
$display("Starting Wallace Tree Multiplier Test");
// Test all 256 combinations
for (x = 0; x<16; x = x + 1) begin
for (y = 0; y< 16; y = y + 1) begin
A = x;
B = y;
expected = x * y;
#10;
if (Product !== expected) begin
$display(
"ERROR: %d x %d | Expected=%d | Got=%d",
x, y, expected, Product
);
errors = errors + 1;
end
end
end
if (errors == 0)
$display("SUCCESS: All 256 test cases PASSED");
else
$display("FAILURE: %d test cases FAILED", errors);
$finish;
end
endmodule
