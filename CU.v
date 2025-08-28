module CU
(
    input [6:0] OP,
    input [2:0] funct3,
    input funct7 , zero , sign,
    output PCSrc , ResultSrc , MemWrite , ALUSrc , RegWrite,
    output [2:0] AlUcontrol,
    output [1:0] ImmSrc
);

wire branch;
wire [1:0] ALUOP;

MAIN_DEC MD 
(
.Opcode(OP), 
.branch(branch), 
.ResultSrc(ResultSrc), 
.MemWrite(MemWrite),
.ALUSrc(ALUSrc), 
.RegWrite(RegWrite),
.ImmSrc(ImmSrc),
.ALUOP(ALUOP)
);

ALU_DEC AD
( 
.ALUOP(ALUOP),
.funct3(funct3),
.OP5(OP[5]),
.funct7(funct7),
.AlUcontrol(AlUcontrol) 
);

Branch BR
(
.zero(zero),
.branch(branch),
.sign(sign),
.funct3(funct3),
.PCSrc(PCSrc)
);
endmodule