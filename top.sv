module top (
    input clk, rst,
    input seq_in,
    output moore_out,
    output mealy_out
);

    moore moore_inst(
        .clk(clk),
        .rst(rst),
        .seq_in(seq_in),
        .moore_out(moore_out)
    );

    mealy mealy_inst(
        .clk(clk),
        .rst(rst),
        .seq_in(seq_in),
        .mealy_out(mealy_out)
    );

endmodule

module moore(
    input clk, rst,
    input seq_in,
    output moore_out
);

    reg [2:0] state;

    localparam S0=0,S1=1,S2=2,S3=3,S4=4;

    always @(posedge clk or posedge rst) begin
        if(rst)
            state <= S0;
        else begin
            case(state)
                S0: state <= seq_in ? S1 : S0;
                S1: state <= seq_in ? S1 : S2;
                S2: state <= seq_in ? S1 : S3;
                S3: state <= seq_in ? S4 : S0;
                S4: state <= seq_in ? S1 : S2;
            endcase
        end
    end

    assign moore_out = (state == S4);

endmodule


module mealy(
    input clk, rst,
    input seq_in,
    output mealy_out
);

    reg [1:0] state;

    localparam S0=0,S1=1,S2=2,S3=3;

    always @(posedge clk or posedge rst) begin
        if(rst)
            state <= S0;
        else begin
            case(state)
                S0: state <= seq_in ? S1 : S0;
                S1: state <= seq_in ? S1 : S2;
                S2: state <= seq_in ? S1 : S3;
                S3: state <= seq_in ? S1 : S0;
            endcase
        end
    end

    assign mealy_out = (state == S3) && seq_in;

endmodule
