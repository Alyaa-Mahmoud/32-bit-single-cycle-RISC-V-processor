module ALU_DEC
(
    input [1:0] ALUOP,
    input [2:0] funct3,
    input OP5 , funct7,
    output reg [2:0] AlUcontrol 
);

always@(*)
begin
  case(ALUOP)
  2'b00:
  AlUcontrol = 3'b000;

  2'b01:
  begin
    if(funct3 == 3'b000 || funct3 == 3'b001 || funct3 == 3'b100)
    AlUcontrol = 3'b010;
    else
    AlUcontrol = 3'b000;
  end

  2'b10:
    begin
    case(funct3)
    3'b000: 
    begin
      if({OP5,funct7} == 2'b00 || {OP5,funct7} == 2'b01 || {OP5,funct7} == 2'b10)
      AlUcontrol = 3'b000;
      else 
      AlUcontrol = 3'b010;
    end
    3'b001:
    AlUcontrol = 3'b001;
    3'b100:
    AlUcontrol = 3'b100;
    3'b101:
    AlUcontrol = 3'b101;
    3'b110:
    AlUcontrol = 3'b110;
    3'b111:
    AlUcontrol = 3'b111;
    default: 
    AlUcontrol = 3'b000;
    endcase
  end
  default:
  AlUcontrol = 3'b000;
  endcase
end
endmodule