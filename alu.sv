module alu #(
  parameter int DATA_WIDTH = 8
)(
  input  logic [DATA_WIDTH-1:0] a_i,
  input  logic [DATA_WIDTH-1:0] b_i,
  input  common_pkg::alu_op_e   op_i,
  output logic [DATA_WIDTH-1:0] result_o,
  output logic                  zero_o,
  output logic                  carry_o,
  output logic                  overflow_o
);

  import common_pkg::*;

  logic [DATA_WIDTH:0] ext_result;

  always_comb begin
    ext_result = '0;
    overflow_o = 1'b0;

    case (op_i)
      ALU_ADD: begin
        ext_result = a_i + b_i;
        overflow_o = (a_i[DATA_WIDTH-1] == b_i[DATA_WIDTH-1]) && (ext_result[DATA_WIDTH-1] != a_i[DATA_WIDTH-1]);
      end
      ALU_SUB: begin
        ext_result = a_i - b_i;
        overflow_o = (a_i[DATA_WIDTH-1] != b_i[DATA_WIDTH-1]) && (ext_result[DATA_WIDTH-1] != a_i[DATA_WIDTH-1]);
      end
      ALU_AND: ext_result = {1'b0, a_i & b_i};
      ALU_OR:  ext_result = {1'b0, a_i | b_i};
      ALU_XOR: ext_result = {1'b0, a_i ^ b_i};
      ALU_SLL: ext_result = {1'b0, a_i << b_i[2:0]};
      ALU_SRL: ext_result = {1'b0, a_i >> b_i[2:0]};
      ALU_SRA: ext_result = {1'b0, $signed(a_i) >>> b_i[2:0]};
      default: ext_result = '0;
    endcase
  end

  assign result_o = ext_result[DATA_WIDTH-1:0];
  assign carry_o  = ext_result[DATA_WIDTH];
  assign zero_o   = (result_o == '0);

endmodule
