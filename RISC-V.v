module RISC_v(input clk , areset);
wire [31:0] SrcA,SrcB,ALUResult,PC,instr,WriteData,ReadData,ImmExt,Result,PCNext;
wire [2:0] ALUControl;
wire [1:0] ImmSrc;
wire zero,AlUSrc,sign,load,PCSrc,RegWrite,MemWrite,ResultSrc;

ALU Top_ALU
(
    .A(SrcA), 
    .B(SrcB), 
    .opcode(ALUControl),
    .Zero(zero),
    .sign_flag(sign), 
    .ALU_result(ALUResult)
);

Program_Counter Top_PC
(
    .areset(areset), 
    .load(1'b1), 
    .PCSrc(PCSrc), 
    .clk(clk), 
    .ImmExt(ImmExt), 
    .PC(PC),
    .PCNext(PCNext)
);

instr_mem Top_Instr_Mem
(
    .A(PC),
    .RD(instr)
);
Register_File #(.width(32), .depth(32)) Top_Reg_File
(
    .clk(clk), 
    .reset(areset), 
    .WE3(RegWrite), 
    .A1(instr[19:15]), 
    .A2(instr[24:20]), 
    .A3(instr[11:7]), 
    .WD3(Result),
    .RD1(SrcA), 
    .RD2(WriteData)
);
Data_mem Top_Data_Mem
(
    .clk(clk), 
    .we(MemWrite),
    .A(ALUResult),
    .WD(WriteData),
    .RD(ReadData)
);
CU Top_CU
(
    .OP(instr[6:0]),
    .funct3(instr[14:12]),
    .funct7(instr[30]), 
    .zero(zero), 
    .sign(sign),
    .PCSrc(PCSrc), 
    .ResultSrc(ResultSrc), 
    .MemWrite(MemWrite),
    .ALUSrc(AlUSrc), 
    .RegWrite(RegWrite),
    .AlUcontrol(ALUControl),
    .ImmSrc(ImmSrc)
);
Sign_Ext Top_Sign_Ext
(
    .ImmSrc(ImmSrc),
    .instr(instr),
    .ImmExt(ImmExt)
);

assign SrcB = AlUSrc? ImmExt : WriteData;
assign Result = ResultSrc? ReadData : ALUResult;
endmodule
