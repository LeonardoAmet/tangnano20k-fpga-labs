# Tang Nano 20K – Counter on LEDs

Muestra los bits de un contador en 6 LEDs (LED0 = LSB).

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
- `synth` → genera `build/counter_synth.json`.
- `pnr` → genera `build/counter_pnr.json` (usa `constraints/tangnano20k.cst`).
- `pack` → genera `bit/counter.fs`.
- `flash` → programa la FPGA (`openFPGALoader -b tangnano20k bit/counter.fs`).
- `dirs` → crea carpetas requeridas.
- `clean` → borra `build/` y `bit/`.

---

## 📝 Notas

- Módulo top: `counter`.
- Este lab asume 6 LEDs; si tu placa difiere, ajustá `constraints/tangnano20k.cst`.
