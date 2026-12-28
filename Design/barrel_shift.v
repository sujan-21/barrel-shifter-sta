module barrel_shift (
    input [31:0]i,
    input wire [4:0]shamt,
    input mode,
    output reg[31:0]y
);
reg [31:0]stage1;
reg [31:0]stage2;
reg [31:0]stage3;
reg [31:0]stage4;
reg [31:0]stage5;

always @(*) begin

    // Shifting by 1 bit

    stage1 = shamt[0] ? (
    (mode) ? {1'b0,i[31:1]} : {i[30:0],1'b0}
    ) : i;

    //shifting by 2 bits

    stage2 = shamt[1] ?( 
    (mode) ? {2'b0,stage1[31:2]} : {stage1[29:0],2'b0}
    ) : stage1 ;

    //shifting 4 bit

    stage3 = shamt[2] ?(
    (mode) ? {4'b0,stage2[31:4]} : {stage2[27:0],4'b0}
    ) : stage2; 

    //shifting by 8 bit

    stage4 = shamt[3]?(
    (mode) ? {8'b0,stage3[31:8]} : {stage3[23:0],8'b0}
    ) : stage3;

    //shifting by 16 bit

    stage5 = shamt[4] ?(
    (mode) ? {16'b0,stage4[31:16]} : {stage4[15:0],16'b0}
    ) : stage4; 

    y = stage5;
end
   
endmodule
