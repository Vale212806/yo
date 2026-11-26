# Procesador Monociclo MIPS de 32 Bits (Verilog HDL)

**Proyecto Final — Arquitectura de Computadoras**  
**Universidad de Guadalajara (UDG) — Centro Universitario de Ciencias Exactas e Ingenierías (CUCEI)**  
**Equipo:** Tacos al pastor  
**Repositorio GitHub:** [https://github.com/Vale212806/Proyecto-Final](https://github.com/Vale212806/Proyecto-Final)  
**Reporte Técnico Web:** [https://vale212806.github.io/Proyecto-Final/](https://vale212806.github.io/Proyecto-Final/)  
**Integrantes:**
- Barajas Yañez Valeria
- Montaño Padilla Jessica Fabiola
- García Samaniego Diego Emmanuel

---

## 1. Descripción General del Diseño

Este repositorio contiene el diseño completo, modular y sintetizable en **Verilog-2001** de un procesador **MIPS monociclo de 32 bits** (`CPI = 1`), junto con su banco de pruebas autoverificable (*self-checking testbench*), archivos de inicialización de memoria y reporte técnico interactivo en HTML.

El procesador implementa una arquitectura tipo Harvard modificada (memorias de instrucciones y datos independientes con direccionamiento alineado a palabra de 32 bits) capaz de ejecutar las **13 instrucciones especificadas**:

- **Formato R (5):** `add`, `sub`, `slt`, `or`, `and`
- **Formato I (7):** `addi`, `slti`, `andi`, `ori`, `lw`, `sw`, `beq`
- **Formato J (1):** `j`

### Reglas Arquitectónicas Implementadas
1. **Inmutabilidad de `$zero` (`$0`):** El registro 0 retorna constantemente `32'h00000000` en lectura combinacional y bloquea cualquier escritura síncrona (`wa != 5'd0`).
2. **Avance secuencial del PC:** En ausencia de bifurcación efectiva (`PCSrc = 0`) o salto incondicional (`Jump = 0`), el contador de programa avanza en `PC + 4`.
3. **Bifurcación condicional (`beq`):** Calcula `PC + 4 + (SignExt(imm16) << 2)` y actualiza el `PC` únicamente cuando `Branch = 1` y `Zero = 1`.
4. **Salto incondicional (`j`):** Salta en el mismo ciclo hacia `{PC_plus_4[31:28], instr[25:0], 2'b00}`.
5. **Extensión de inmediatos diferenciada (`ExtOp`):**
   - `ExtOp = 0` (extensión con signo): `addi`, `slti`, `lw`, `sw`, `beq`.
   - `ExtOp = 1` (extensión con ceros): `andi`, `ori`.
6. **Alineación a palabra de 32 bits:** `IMEM` y `DMEM` indexan palabras de 32 bits mediante `addr[9:2]`.

---

## 2. Estructura del Repositorio

```text
MIPS_Monociclo_TacosAlPastor/
├── README.md                    # Documentación general y guía de ejecución
├── rtl/                         # Módulos Verilog sintetizables del procesador
│   ├── mips_monociclo.v         # Módulo Top-Level (integración completa del datapath)
│   ├── pc.v                     # Contador de Programa (PC) de 32 bits
│   ├── adder32.v                # Sumador combinacional de 32 bits
│   ├── mux2to1.v                # Multiplexor 2:1 parametrizable
│   ├── imem.v                   # Memoria de Instrucciones (ROM 256x32)
│   ├── regfile.v                # Banco de 32 registros de 32 bits con protección de $zero
│   ├── imm_extender.v           # Extensor de inmediato (Sign-Extend / Zero-Extend)
│   ├── control_unit.v           # Unidad de Control Principal (ALUOp de 3 bits + ExtOp)
│   ├── alu_control.v            # Decodificador secundario de ALU (ALUCtrl de 4 bits)
│   ├── alu.v                    # Unidad Aritmético-Lógica de 32 bits + bandera Zero
│   └── dmem.v                   # Memoria de Datos (RAM 256x32)
├── sim/                         # Entorno de simulación y vectores de prueba
│   ├── tb_mips_monociclo.v      # Testbench autoverificable (17 casos de prueba)
│   ├── imem.mem                 # Programa de prueba en hexadecimal (20 palabras)
│   ├── reg_init.mem             # Estado inicial del banco de registros
│   ├── dmem.mem                 # Estado inicial de la memoria de datos
│   └── run_modelsim.do          # Script de compilación y ondas para ModelSim/QuestaSim
└── docs/                        # Reporte técnico web listo para GitHub Pages / Netlify
    └── index.html               # Página web interactiva con diagramas, tablas y ondas
```

---

## 3. Pasos para Reproducir la Simulación

### Opción A: ModelSim / QuestaSim
1. Abrir ModelSim y cambiar el directorio de trabajo (`File -> Change Directory`) a la carpeta `sim/`.
2. En la consola Transcript, ejecutar:
   ```tcl
   do run_modelsim.do
   ```
3. Verificar en consola el reporte de las **17 pruebas (`17 PASADAS | 0 FALLIDAS`)** y observar las señales en la ventana *Wave*.

### Opción B: Icarus Verilog + GTKWave
```bash
cd sim
iverilog -o simv ../rtl/*.v tb_mips_monociclo.v
vvp simv
gtkwave mips_monociclo.vcd
```

---

## 4. Despliegue de la Página Web Técnica

El archivo `docs/index.html` es autocontenido y puede publicarse directamente sin dependencias externas en:
- **GitHub Pages:** Subir el repositorio a GitHub, ir a `Settings -> Pages`, seleccionar la rama `main` y la carpeta `/docs`.
- **Netlify:** Arrastrar la carpeta `docs/` o vincular el repositorio configurando `docs` como directorio de publicación.

---

## 5. Herramientas, Versiones y Dependencias

- **Lenguaje de Descripción de Hardware:** Verilog HDL (Estándar IEEE 1364-2001, RTL 100% sintetizable sin retardos `#` en módulos de diseño).
- **Simulador Principal:** ModelSim Intel FPGA Starter Edition / QuestaSim `2020.1` o superior.
- **Simulador Alternativo Open-Source:** Icarus Verilog (`iverilog` `v11.0+` / `v12.0+`) y visor de ondas GTKWave (`v3.3+`).
- **Reporte Web:** HTML5, CSS3 y JavaScript puro (ES6) sin dependencias externas ni frameworks pesados; compatible con cualquier navegador moderno y alojamiento estático (GitHub Pages, Netlify o Vercel).

---

## 6. Distribución de Módulos por Integrante

| Integrante | Módulos Asignados | Archivo(s) Principal(es) |
| :--- | :--- | :--- |
| **Barajas Yañez Valeria** | Integración Top-Level, Unidad de Control, Control ALU, Extensor de Inmediato y Reporte Web | `rtl/mips_monociclo.v`, `rtl/control_unit.v`, `rtl/alu_control.v`, `rtl/imm_extender.v`, `docs/index.html` |
| **Montaño Padilla Jessica Fabiola** | Banco de Registros, ALU, Memoria de Instrucciones y Memoria de Datos | `rtl/regfile.v`, `rtl/alu.v`, `rtl/imem.v`, `rtl/dmem.v`, `rtl/pc.v`, `rtl/adder32.v`, `rtl/mux2to1.v` |
| **García Samaniego Diego Emmanuel** | Testbench Autoverificable, Precarga de Memorias y Validación de Ondas | `sim/tb_mips_monociclo.v`, `sim/imem.mem`, `sim/reg_init.mem`, `sim/dmem.mem`, `sim/run_modelsim.do` |

---

## 7. Declaración de Uso de IA y Código Base

- **Herramienta:** Google Gemini, utilizada como apoyo para la estructuración de módulos RTL en Verilog-2001, generación de vectores de prueba y maquetación del reporte web (`docs/index.html`).
- **Código base adaptado:** El módulo `rtl/alu.v` conserva la codificación `ALUCtrl` del módulo `MIPSALU` visto en clase (`0=AND`, `1=OR`, `2=ADD`, `6=SUB`, `7=SLT`, `12=NOR`), corrigiendo la comparación `SLT` a aritmética con signo (`$signed(a) < $signed(b)`) y asignaciones bloqueantes (`=`).
- **Validación:** Verificación bit a bit de la codificación hexadecimal en `sim/imem.mem` contra el manual MIPS32 y ejecución de las 17 pruebas autoverificables en `sim/tb_mips_monociclo.v`.
