# Tang Nano 20K – Laboratorios con toolchain open source

Colección de proyectos para la **Sipeed Tang Nano 20K**, utilizando exclusivamente herramientas open source: **Yosys**, **nextpnr-himbaechel**, **gowin_pack** y **openFPGALoader** (vía OSS CAD Suite).

Cada laboratorio explora una funcionalidad distinta: desde un simple parpadeo hasta PWM y contadores.

---

## 🧰 Requisitos

- OSS CAD Suite en el PATH (incluye `yosys`, `nextpnr-himbaechel`, `gowin_pack`).
- `openFPGALoader` para programar la placa.

Descargas: [OSS CAD Suite releases](https://github.com/YosysHQ/oss-cad-suite-build/releases)

En WSL2, compartir el USB desde Windows a Linux con `usbipd`.

---

## ⚙️ Instalación (paso a paso)

### Linux (Ubuntu/Debian)

1. Bajá el paquete precompilado de OSS CAD Suite y descomprimilo en tu home.

```bash
tar -xf oss-cad-suite-linux-x64-<fecha>.tgz -C ~/
echo 'export PATH=$HOME/oss-cad-suite/bin:$PATH' >> ~/.bashrc
source ~/.bashrc
```

2. Verificá herramientas:

```bash
yosys -V
nextpnr-himbaechel --version
gowin_pack -h | head -n 1
openFPGALoader --version
```

### Windows + WSL2 (pasar USB FTDI al Linux del WSL)

1. Instalá el driver FTDI VCP en Windows si no lo reconoce:
   - [FTDI VCP Drivers](https://ftdichip.com/drivers/vcp-drivers/)

2. En PowerShell o CMD (Administrador), listá y vinculá el dispositivo FTDI:

```powershell
usbipd list                        # ver BUSID del FTDI (0403:6010)
usbipd bind --b <BUSID>            # primera vez, asocia el dispositivo a usbipd
usbipd attach -a -b <BUSID> -w     # adjunta al WSL actual y reconecta automáticamente
```

3. En Ubuntu/WSL2 verificá que el dispositivo esté visible:

```bash
lsusb
ls /dev/ttyUSB*
openFPGALoader --detect
```

---

## 📂 Estructura del repositorio

```text
tangnano20k-labs/
├── labs/
│   ├── 01_blink/
│   ├── 02_counter_leds/
│   └── 03_led_glow/
├── LICENSE
└── README.md
```

Cada laboratorio contiene:

- `src/` → código Verilog del experimento
- `constraints/` → archivo `.cst` con pines asignados
- `Makefile` → flujo completo de compilación y programación

---

## 🔬 Laboratorios disponibles

| N°  | Proyecto                             | Descripción breve                                |
| --- | ------------------------------------ | ------------------------------------------------ |
| 1️⃣ | [Blink](labs/01_blink)               | LED parpadeante básico con divisor de frecuencia |
| 2️⃣ | [Counter LEDs](labs/02_counter_leds) | Contador binario visualizado con LEDs            |
| 3️⃣ | [LED Glow](labs/03_led_glow)         | Brillo variable mediante PWM suave               |

---

## 🚀 Uso rápido

Entrá al lab que quieras y corré `make`:

```bash
cd labs/01_blink
make bit
make flash
```

Los artefactos generados se guardan en:

```
build/   → archivos JSON intermedios
bit/     → bitstream .fs listo para programar
```

---

## 🎯 Targets disponibles (en cada lab)

- `all` → alias de `bit`.
- `synth` → genera JSON de síntesis (Yosys).
- `pnr` → place & route (nextpnr, usa `.cst`).
- `pack` → genera bitstream `.fs` (gowin_pack).
- `flash` → programa la FPGA con `openFPGALoader -b tangnano20k`.
- `dirs` → crea carpetas requeridas.
- `clean` → borra `build/` y `bit/`.

Make es incremental: sólo recompila lo necesario.

---

## 📝 Notas

- Artefactos generados viven en `build/` y `bit/`.
- Para otra placa (p. ej. Tang Nano 9K) cambiá `DEVICE` y `FAMILY` en el `Makefile` del lab.

---

## 🧩 Solución de problemas (FAQ)

- No se encuentra una herramienta (p. ej. `nextpnr-himbaechel: command not found`):
  - Asegurate de haber agregado `$HOME/oss-cad-suite/bin` al `PATH` y de haber hecho `source ~/.bashrc`.
  - Verificá versiones con:

```bash
which yosys && yosys -V
which nextpnr-himbaechel && nextpnr-himbaechel --version
which gowin_pack && gowin_pack -h | head -n 1
which openFPGALoader && openFPGALoader --version
```

- `make bit` falla por constraints o pines:
  - Revisá `constraints/tangnano20k.cst` (nombres de puertos deben coincidir con los del módulo top).

- `openFPGALoader` no detecta el dispositivo:
  - En WSL2: reintentá `usbipd attach -a -b <BUSID> -w` y corré `openFPGALoader --detect`.
  - Probá con permisos: `sudo openFPGALoader --detect` (o configurá reglas udev si querés evitar sudo).

- La compilación no se actualiza cuando cambio el HDL:
  - `make clean` para forzar recompilar desde cero.

- Quiero ver más detalle del flujo:
  - Ejecutá etapas por separado: `make synth`, `make pnr`, `make pack`.
  - Agregá `-v`/`-d` según la herramienta (ver help de cada una).

---

## 📜 Licencia

Este conjunto de laboratorios está bajo licencia MIT. Ver el archivo [LICENSE](./LICENSE).
