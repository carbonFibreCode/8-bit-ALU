module alu_tb;

  import common_pkg::*;

  parameter int DATA_WIDTH = 8;

  logic [DATA_WIDTH-1:0] a;
  logic [DATA_WIDTH-1:0] b;
  alu_op_e               op;
  logic [DATA_WIDTH-1:0] result;
  logic                  zero;
  logic                  carry;
  logic                  overflow;

  alu #(
    .DATA_WIDTH(DATA_WIDTH)
  ) dut (
    .a_i(a),
    .b_i(b),
    .op_i(op),
    .result_o(result),
    .zero_o(zero),
    .carry_o(carry),
    .overflow_o(overflow)
  );

  // Removed class since iverilog doesn't support constraints

  initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    // Basic directed tests
    $display("--- Starting Directed Tests ---");
    
    // ADD
    a = 8'h05; b = 8'h0A; op = ALU_ADD; #10;
    if (result !== 8'h0F) $error("ADD failed: %h + %h = %h (Expected %h)", a, b, result, 8'h0F);
    else $display("ADD passed.");

    // SUB
    a = 8'h0A; b = 8'h05; op = ALU_SUB; #10;
    if (result !== 8'h05) $error("SUB failed: %h - %h = %h (Expected %h)", a, b, result, 8'h05);
    else $display("SUB passed.");

    // AND
    a = 8'hF0; b = 8'h0F; op = ALU_AND; #10;
    if (result !== 8'h00) $error("AND failed: %h & %h = %h (Expected %h)", a, b, result, 8'h00);
    else $display("AND passed.");

    // OR
    a = 8'hF0; b = 8'h0F; op = ALU_OR; #10;
    if (result !== 8'hFF) $error("OR failed: %h | %h = %h (Expected %h)", a, b, result, 8'hFF);
    else $display("OR passed.");

    // Shift Left Logical
    a = 8'h01; b = 8'h03; op = ALU_SLL; #10;
    if (result !== 8'h08) $error("SLL failed: %h << %h = %h (Expected %h)", a, b, result, 8'h08);
    else $display("SLL passed.");

    // Randomized tests
    $display("\n--- Starting Randomized Tests ---");
    begin
      int num_tests = 50;
      int passed = 0;
      int r_op;

      for (int i = 0; i < num_tests; i++) begin
        a = $urandom;
        b = $urandom;
        r_op = $urandom_range(0, 7);
        op = alu_op_e'(r_op);
        
        // Constraint shift amounts to be within bounds
        if (op == ALU_SLL || op == ALU_SRL || op == ALU_SRA) begin
          b = b % DATA_WIDTH;
        end

        #10;
        
        // Simple assertion just to ensure no X's in result for valid op
        if (^result === 1'bx) begin
          $error("Unknown (X) in result for op %d with a=%h, b=%h", op, a, b);
        end else begin
          passed++;
        end
      end
      $display("Randomized tests completed: %0d/%0d passed.", passed, num_tests);
    end

    $display("\n--- ALU Verification Complete ---");
    $finish;
  end

endmodule
