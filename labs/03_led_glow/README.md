# Tang Nano 20K – LED Glow

Efecto de dimerización gradual (PWM) en 6 LEDs con offsets de fase.

---

## 🧰 Requisitos

- OSS CAD Suite en el PATH (incluye `yosys`, `nextpnr-himbaechel`, `gowin_pack`).
- `openFPGALoader` para programar la placa.

---

## 🚀 Uso rápido

```bash
make bit
make flash
```

---

## 🎯 Targets disponibles

- `all` → alias de `bit`.
- `synth` → genera `build/led_glow_synth.json`.
- `pnr` → genera `build/led_glow_pnr.json` (usa `constraints/tangnano20k.cst`).
- `pack` → genera `bit/led_glow.fs`.
- `flash` → programa la FPGA (`openFPGALoader -b tangnano20k bit/led_glow.fs`).
- `dirs` → crea carpetas requeridas.
- `clean` → borra `build/` y `bit/`.

---

## 📝 Notas

- Módulo top: `led_glow`.
- Este lab asume 6 LEDs; si tu placa difiere, ajustá `constraints/tangnano20k.cst`.
