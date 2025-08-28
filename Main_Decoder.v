module MAIN_DEC
(
    input [6:0]Opcode,
    output reg branch , ResultSrc , MemWrite , ALUSrc , RegWrite,
    output reg [1:0]ImmSrc, ALUOP
);

always@(*)
begin
  case(Opcode)
  7'b0000011:
  begin
    RegWrite = 1;
    ImmSrc = 2'b00;
    ALUSrc = 1;
    MemWrite = 0;
    ResultSrc = 1;
    branch = 0;
    ALUOP = 2'b00;
  end

  7'b0100011:
  begin
    RegWrite = 0;
    ImmSrc = 2'b01;
    ALUSrc = 1;
    MemWrite = 1;
    ResultSrc = 0;
    branch = 0;
    ALUOP = 2'b00;
  end

  7'b0110011:
  begin
    RegWrite = 1;
    ImmSrc = 2'b00;
    ALUSrc = 0;
    MemWrite = 0;
    ResultSrc = 0;
    branch = 0;
    ALUOP = 2'b10;
  end

  7'b0010011: 
  begin
    RegWrite = 1;
    ImmSrc = 2'b00;
    ALUSrc = 1;
    MemWrite = 0;
    ResultSrc = 0;
    branch = 0;
    ALUOP = 2'b10;
  end

  7'b1100011: 
  begin
    RegWrite = 0;
    ImmSrc = 2'b10;
    ALUSrc = 0;
    MemWrite = 0;
    ResultSrc = 0;
    branch = 1;
    ALUOP = 2'b01;
  end

  default:
  begin
    RegWrite = 0;
    ImmSrc = 2'b00;
    ALUSrc = 0;
    MemWrite = 0;
    ResultSrc = 0;
    branch = 0;
    ALUOP = 2'b00;
  end
  endcase
end
endmodule