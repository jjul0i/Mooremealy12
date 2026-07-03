// TOPO
module top (
  input clk, rst, 
  input seq_in,
  output moore_out, mealy_out
);

  moore moore_inst (
    .clk(clk),
    .rst(rst),
    .seq_in(seq_in),
    .moore_out(moore_out)
  );

  mealy mealy_inst (
    .clk(clk),
    .rst(rst),
    .seq_in(seq_in),
    .mealy_out(mealy_out)
  );

endmodule


// MOORE (detecta 1001)
module moore (
  input clk, rst,
  input seq_in,
  output reg moore_out
);

  reg [2:0] state;

  parameter S0=0, S1=1, S2=2, S3=3, S4=4;

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      state <= S0;
    end else begin
      case(state)
        S0: state <= seq_in ? S1 : S0;
        S1: state <= seq_in ? S1 : S2;
        S2: state <= seq_in ? S1 : S3;
        S3: state <= seq_in ? S4 : S0;
        S4: state <= seq_in ? S1 : S2; // sobreposição
        default: state <= S0;
      endcase
    end
  end

  always @(*) begin
    moore_out = (state == S4);
  end

endmodule


// MEALY (detecta 1001)
module mealy (
  input clk, rst,
  input seq_in,
  output reg mealy_out
);

  reg [1:0] state;

  parameter S0=0, S1=1, S2=2, S3=3;

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      state <= S0;
      mealy_out <= 0;
    end else begin
      case(state)
        S0: begin
          state <= seq_in ? S1 : S0;
          mealy_out <= 0;
        end

        S1: begin
          state <= seq_in ? S1 : S2;
          mealy_out <= 0;
        end

        S2: begin
          state <= seq_in ? S1 : S3;
          mealy_out <= 0;
        end

        S3: begin
          if (seq_in) begin
            state <= S1;
            mealy_out <= 1; // detecta aqui
          end else begin
            state <= S0;
            mealy_out <= 0;
          end
        end

        default: begin
          state <= S0;
          mealy_out <= 0;
        end
      endcase
    end
  end

endmodule
