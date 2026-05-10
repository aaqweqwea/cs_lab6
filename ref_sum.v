module ref_sum(a, b, cin, sum, cout);
    input [6:0] a, b;
    input cin;
    output [6:0] sum;
    output cout;

    wire [7:0] result;

    assign result = {1'b0, a} + {1'b0, b} + cin;
    assign sum = result[6:0];
    assign cout = result[7];
endmodule