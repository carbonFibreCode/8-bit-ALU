package common_pkg;
  // ALU Opcodes
  typedef enum logic [2:0] {
    ALU_ADD  = 3'b000,
    ALU_SUB  = 3'b001,
    ALU_AND  = 3'b010,
    ALU_OR   = 3'b011,
    ALU_XOR  = 3'b100,
    ALU_SLL  = 3'b101, // Shift Left Logical
    ALU_SRL  = 3'b110, // Shift Right Logical
    ALU_SRA  = 3'b111  // Shift Right Arithmetic
  } alu_op_e;
  
  // Define standard baud rates
  parameter int BAUD_115200 = 115200;
  parameter int CLK_FREQ_100M = 100_000_000;
endpackage
