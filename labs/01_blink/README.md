# Tang Nano 20K – Blink

Ejemplo mínimo de parpadeo usando un divisor de reloj.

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
- `synth` → genera `build/blinky_synth.json`.
- `pnr` → genera `build/blinky_pnr.json` (usa `constraints/tangnano20k.cst`).
- `pack` → genera `bit/blinky.fs`.
- `flash` → programa la FPGA (`openFPGALoader -b tangnano20k bit/blinky.fs`).
- `dirs` → crea carpetas requeridas.
- `clean` → borra `build/` y `bit/`.

---

## 📝 Notas

- Módulo top: `blinky`.
- Si el LED no coincide, ajustá `constraints/tangnano20k.cst`.
