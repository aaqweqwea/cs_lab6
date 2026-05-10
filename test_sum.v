`timescale 1ns/1ps

module test_sum;
    reg [6:0] a;
    reg [6:0] b;
    reg cin;

    wire [6:0] my_result;
    wire [6:0] ref_result;
    wire my_cout;
    wire ref_cout;

    integer errors;

    my_sum my_block(a, b, cin, my_result, my_cout);
    ref_sum ref_block(a, b, cin, ref_result, ref_cout);

    task check_case;
        input [6:0] a_value;
        input [6:0] b_value;
        input cin_value;
        begin
            a = a_value;
            b = b_value;
            cin = cin_value;
            #10;

            $display("time=%0t a=%h b=%h cin=%b my=%h my_cout=%b ref=%h ref_cout=%b",
                     $time, a, b, cin, my_result, my_cout, ref_result, ref_cout);

            if ({my_cout, my_result} !== {ref_cout, ref_result}) begin
                errors = errors + 1;
                $display("error: mismatch detected");
            end
        end
    endtask

    initial begin
        errors = 0;

        check_case(7'h00, 7'h00, 1'b0);
        check_case(7'h01, 7'h02, 1'b0);
        check_case(7'h0F, 7'h01, 1'b0);
        check_case(7'h15, 7'h2A, 1'b1);
        check_case(7'h2A, 7'h15, 1'b0);
        check_case(7'h3F, 7'h01, 1'b0);
        check_case(7'h40, 7'h40, 1'b0);
        check_case(7'h7E, 7'h01, 1'b1);
        check_case(7'h7F, 7'h00, 1'b1);
        check_case(7'h7F, 7'h7F, 1'b0);
        check_case(7'h7F, 7'h7F, 1'b1);

        if (errors == 0)
            $display("test result: all cases passed");
        else
            $display("test result: errors=%0d", errors);

        $finish;
    end
endmodule