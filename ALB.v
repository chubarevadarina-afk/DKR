module ALB_Chubareva (
    input [3:0] R,
    input [3:0] S,
    input CI,
    input [2:0] H,
    input [1:0] I,
    output reg [3:0] Y,
    output reg [3:0] Y_norm,
    output reg CO,
    output reg VO,
    output reg NO,
    output reg ZO
);
    wire [4:0] add_res = R + S + CI;
    wire [4:0] sub_res = R - S - 1 + CI;
    wire [3:0] xor_res = R ^ S;
    wire [3:0] or_res  = R | S;
    always @(*) begin
        if (H == 3'b000) begin 
            case (I)
                2'b00: begin
                    Y = sub_res[3:0];
                    CO = sub_res[4];
                    VO = (R[3] != S[3]) && (Y[3] != R[3]);
                end
                2'b01: begin
                    Y = xor_res;
                    CO = 0;
                    VO = 0;
                end
                2'b10: begin
                    Y = or_res;
                    CO = 0;
                    VO = 0;
                end
                2'b11: begin
                    Y = add_res[3:0];
                    CO = add_res[4];
                    VO = (R[3] == S[3]) && (Y[3] != R[3]);
                end
                default: begin
                    Y = 4'b0000;
                    CO = 0;
                    VO = 0;
                end
            endcase
        end else begin
            Y = 4'b0000;
            CO = 0;
            VO = 0;
        end
        NO = Y[3];
        ZO = (Y == 4'b0000);
        if (Y[3] !== Y[2]) begin
            Y_norm = {1'b0, Y[3:1]};
        end else begin
            Y_norm = Y;
        end
    end
endmodule