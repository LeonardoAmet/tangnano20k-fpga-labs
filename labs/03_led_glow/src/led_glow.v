// SPDX-License-Identifier: MIT

// LED Glow - Efecto de dimerización gradual con PWM
// - 6 LEDs con offsets de fase para desfasar el brillo entre ellos
// - Verilog-2005 compatible (evita declaraciones locales dentro de always)
//
// Idea general:
// 1) clkdiv genera ticks lentos a partir del reloj de entrada.
// 2) fade es una rampa de 0..255 que avanza en esos ticks (sawtooth).
// 3) A cada LED se le suma un offset de fase para que no todos cambien al mismo tiempo.
// 4) Con val (fade+offset) se construye una onda triangular tri_r (0..254..0).
// 5) Se compara tri_r contra un contador PWM (pwm_cnt) para obtener un duty variable = brillo.

module led_glow(input clk, output [5:0] led);

  // 1) Reloj base: divisor para generar distintas velocidades (ticks lentos)
  //    clkdiv se incrementa con cada flanco de clk; usamos sus bits bajos para eventos periódicos.
  reg [24:0] clkdiv = 0;
  always @(posedge clk) clkdiv <= clkdiv + 1;

  // 2) Contador PWM (8-bit) para resolución de brillo (duty cycle)
  //    Recorre 0..255 continuamente; el brillo es pwm_cnt < tri_r.
  reg [7:0] pwm_cnt = 0;
  always @(posedge clk) pwm_cnt <= pwm_cnt + 1;

  // 3) Rampa de 8 bits (fade) que avanza cada cierto tiempo (según el reloj)
  //    fade_tick se activa cuando los 16 bits bajos de clkdiv son 0 (evento poco frecuente).
  //    Ajusta este umbral (usar más/menos bits) para acelerar o desacelerar el efecto glow.
  wire fade_tick = (clkdiv[15:0] == 16'd0);
  reg  [7:0] fade = 8'd0; // 0..255
  always @(posedge clk) begin
    if (fade_tick)
      fade <= fade + 8'd1; // Incremento de la rampa (0..255, vuelve a 0). Ritmo visible del glow.
  end

  // 4) Offsets de fase para 6 LEDs (~256/6)
  //    Permiten que cada LED esté en un punto distinto de la rampa/triángulo.
  localparam [7:0] OFF0 = 8'd0;
  localparam [7:0] OFF1 = 8'd43;
  localparam [7:0] OFF2 = 8'd85;
  localparam [7:0] OFF3 = 8'd128;
  localparam [7:0] OFF4 = 8'd171;
  localparam [7:0] OFF5 = 8'd213;

  // 5) Triangular + PWM (unrolled) para compatibilidad con Yosys
  //    Construimos tri_r desde val = fade + OFFi.
  //    Triangular con suma en vez de shifts para mantener estilo simple:
  //      - Si val[7] == 0  -> tri_r = 2*val       (sube 0..254)
  //      - Si val[7] == 1  -> tri_r = 2*(~val)    (baja 254..0)
  //    Nota: tri_r toma valores pares 0..254 (no 255). Si se requiere 255, OR con 1.
  generate
    begin : GLOW0
      wire [7:0] val;
      reg  [7:0] tri_r;
      assign val = fade + OFF0;
      always @* begin
        if (val[7] == 1'b0)
          tri_r = val + val;
        else
          tri_r = (~val) + (~val);
      end
      // PWM: LED ON cuando el contador es menor a la referencia triangular
      assign led[0] = (pwm_cnt < tri_r);
    end

    begin : GLOW1
      wire [7:0] val;
      reg  [7:0] tri_r;
      assign val = fade + OFF1;
      always @* begin
        if (val[7] == 1'b0)
          tri_r = val + val;
        else
          tri_r = (~val) + (~val);
      end
      // PWM para LED1
      assign led[1] = (pwm_cnt < tri_r);
    end

    begin : GLOW2
      wire [7:0] val;
      reg  [7:0] tri_r;
      assign val = fade + OFF2;
      always @* begin
        if (val[7] == 1'b0)
          tri_r = val + val;
        else
          tri_r = (~val) + (~val);
      end
      // PWM para LED2
      assign led[2] = (pwm_cnt < tri_r);
    end

    begin : GLOW3
      wire [7:0] val;
      reg  [7:0] tri_r;
      assign val = fade + OFF3;
      always @* begin
        if (val[7] == 1'b0)
          tri_r = val + val;
        else
          tri_r = (~val) + (~val);
      end
      // PWM para LED3
      assign led[3] = (pwm_cnt < tri_r);
    end

    begin : GLOW4
      wire [7:0] val;
      reg  [7:0] tri_r;
      assign val = fade + OFF4;
      always @* begin
        if (val[7] == 1'b0)
          tri_r = val + val;
        else
          tri_r = (~val) + (~val);
      end
      // PWM para LED4
      assign led[4] = (pwm_cnt < tri_r);
    end

    begin : GLOW5
      wire [7:0] val;
      reg  [7:0] tri_r;
      assign val = fade + OFF5;
      always @* begin
        if (val[7] == 1'b0)
          tri_r = val + val;
        else
          tri_r = (~val) + (~val);
      end
      // PWM para LED5
      assign led[5] = (pwm_cnt < tri_r);
    end
  endgenerate

endmodule
