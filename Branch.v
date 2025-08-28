module Branch
(
    input zero, branch, sign,
    input [2:0] funct3,
    output reg PCSrc
); 

always@(*)
begin
  case(funct3)
  3'b000:
    PCSrc = zero & branch;

  3'b001:
    PCSrc = ~zero & branch;

  3'b100:
    PCSrc = sign & branch;

  default:
  PCSrc = 0;
  endcase
end
endmodule

