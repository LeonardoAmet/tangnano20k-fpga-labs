// SPDX-License-Identifier: MIT

// Counter to LEDs: muestra los bits menos significativos del contador en un bus de LEDs
module counter(input clk, output [5:0] led);
  // contador suficientemente grande para ver el cambio en LEDs
  reg [24:0] cnt = 0;
  always @(posedge clk) cnt <= cnt + 1;
  // mapear los 6 LSB del contador a los leds (LED0 = LSB)
  assign led = cnt[24:19];
endmodule
