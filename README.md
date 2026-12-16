<p align="center">
  <img src="assets/digital-logic-hero.svg" alt="Roundabout traffic-light controller project banner" width="100%">
</p>

<p align="center">
  <a href="https://github.com/lhlizdabezt/DienTuSo/releases/latest"><img src="https://img.shields.io/github/v/release/lhlizdabezt/DienTuSo?style=flat-square&label=release" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/course-ETC00002-0f766e?style=flat-square" alt="Course ETC00002">
  <img src="https://img.shields.io/badge/design-gate--level_JK-1d4ed8?style=flat-square" alt="Gate-level JK design">
  <img src="https://img.shields.io/badge/verification-passing-15803d?style=flat-square" alt="Verification passing">
</p>

<p align="center">
  <a href="https://youtu.be/cp_W2NxVCSE">Video demonstration</a> |
  <a href="simulation/roundabout-final-link.txt">CircuitJS launch link</a> |
  <a href="docs/video-narration.md">Video narration</a> |
  <a href="https://github.com/lhlizdabezt/DienTuSo/releases/latest">Report and slides</a>
</p>

# Roundabout Traffic-Light Controller

Our two-person team built a four-way signal controller with an NE555 oscillator, four JK flip-flops and a gate decoder. A selector switches between automatic cycling and manual steps. The breadboard uses discrete logic throughout.

The design repeats ten states in the order `8, 9, 10, 11, 12, 0, 1, 2, 3, 4`. Each opposing pair gets four counts of green and one of yellow. The [wiring check](scripts/check_wiring.py) reads the CircuitJS export and checks all 16 possible counter values, including six outside the normal cycle. The [one-page reference](docs/wiring.pdf) shows the calculations for one recovery step.

This course prototype models settled logic levels. The checks do not establish safe operation on public roads.

<p align="center">
  <img src="assets/roundabout-motion.gif" alt="Animated ten-state traffic-light sequence" width="880">
</p>

<p align="center"><em>Figure 1. One cycle of the ten-state 4-1-4-1 sequence.</em></p>

## System design

<p align="center">
  <img src="assets/seminar/01_overall_architecture.png" alt="Controller architecture from oscillator to traffic-light outputs" width="940">
</p>

<p align="center"><em>Figure 2. Gate-level architecture of the automatic/manual controller.</em></p>

The selected clock drives a four-bit JK state counter. Combinational logic decodes the two most significant state bits into the paired traffic-light outputs.

| Phase | Valid states | A/C output | B/D output | Duration |
|---|---:|---|---|---:|
| A/C movement | 8, 9, 10, 11 | Green | Red | 4 counts |
| A/C clearance | 12 | Yellow | Red | 1 count |
| B/D movement | 0, 1, 2, 3 | Red | Green | 4 counts |
| B/D clearance | 4 | Red | Yellow | 1 count |

<p align="center">
  <img src="assets/seminar/02_state_diagram.png" alt="Ten-state controller sequence diagram" width="900">
</p>

<p align="center"><em>Figure 3. Valid state cycle and paired signal phases.</em></p>

## Logic model

For a JK flip-flop, the next-state relation is `Q+ = JQ' + K'Q`. Karnaugh-map minimization gives the following counter inputs:

| Flip-flop | J input | K input |
|---|---|---|
| Q3 | `J3 = Q2` | `K3 = Q2` |
| Q2 | `J2 = Q1 Q0` | `K2 = 1` |
| Q1 | `J1 = Q0` | `K1 = Q0` |
| Q0 | `J0 = Q2'` | `K0 = 1` |

The paired output decoder is:

| Signal group | Green | Yellow | Red |
|---|---|---|---|
| A/C | `G_AC = Q3 Q2'` | `Y_AC = Q3 Q2` | `R_AC = Q3'` |
| B/D | `G_BD = Q3' Q2'` | `Y_BD = Q3' Q2` | `R_BD = Q3` |

For each stable four-bit input, the model selects exactly one color for A/C and one for B/D. It always selects red for the opposing pair when one pair shows green or yellow.

| Unused state | A/C before the clock edge | B/D before the clock edge | Next state |
|---|---|---|---|
| 5 or 6 | Red | Yellow | 10 |
| 7 | Red | Yellow | 8 |
| 13 or 14 | Yellow | Red | 2 |
| 15 | Yellow | Red | 0 |

The unused states rejoin the valid cycle on the next selected clock edge. These results describe the Boolean model evaluated at stable inputs. The hardware demonstration records the automatic and manual clock modes separately.

<p align="center">
  <img src="assets/seminar/03_jk_karnaugh_maps.png" alt="Karnaugh maps for the four JK flip-flop input pairs" width="940">
</p>

<p align="center"><em>Figure 4. JK excitation maps and minimized expressions.</em></p>

<p align="center">
  <img src="assets/seminar/04_timing_diagram.png" alt="Timing diagram for the ten-state traffic-light sequence" width="940">
</p>

<p align="center"><em>Figure 5. Counter state and decoder-output timing across one complete cycle.</em></p>

## Simulation and hardware evidence

| CircuitJS model | Breadboard prototype |
|---|---|
| <img src="assets/circuitjs-preview.png" alt="CircuitJS overview of the final controller" width="560"> | <img src="assets/seminar/hardware-front.jpg" alt="Breadboard prototype with four traffic-light modules" width="560"> |
| Final gate-level simulation with clock selection, JK counter, decoder, and signal outputs. | Physical course prototype used for automatic-cycle and manual-step demonstrations. |

The evidence records functional behavior in the documented course setup. It does not constitute environmental, reliability, or road-safety certification.

### Four simulated phases

Each capture shows one of the four lamp patterns in CircuitJS. The horizontal pair represents A/C. The vertical pair represents B/D. All four green counts for a pair produce the same visible pattern.

| A/C green | A/C yellow |
| --- | --- |
| ![States 8 through 11, B/D red](assets/seminar/phase-08-ac-green.jpg) | ![State 12, B/D red](assets/seminar/phase-12-ac-yellow.jpg) |
| **B/D green** | **B/D yellow** |
| ![States 0 through 3, A/C red](assets/seminar/phase-00-bd-green.jpg) | ![State 4, A/C red](assets/seminar/phase-04-bd-yellow.jpg) |

### Breadboard wiring

| Four signal heads | Wiring from above |
| --- | --- |
| <img src="assets/seminar/signal-heads.jpg" width="295" alt="Four plug-in modules with red, yellow and green LEDs"> | <img src="assets/seminar/jumper-wiring.jpg" width="295" alt="Jumper wires between the logic packages on the left and four signal modules on the right"> |

These assembly views record the physical connections. For timing and phase changes, see the [recorded demonstration](https://youtu.be/cp_W2NxVCSE).

## Worked examples

The [Digital Electronics worked examples](docs/digital-electronics-worked-examples.pdf) cover pulse timing, two's-complement overflow, Gray code, XOR, and voltage noise margins. The final example applies Boolean reasoning to the controller's green-signal decoder. The [Typst source](docs/digital-electronics-worked-examples.typ) builds with `typst compile docs/digital-electronics-worked-examples.typ`.

The [Chapter 1 solutions](docs/digital-electronics-digital-concepts.pdf) explain 75 answers on signals, pulse timing, analog-to-digital and digital-to-analog conversion, logic functions, and IC packaging. The [Typst source](docs/digital-electronics-digital-concepts.typ) is editable.

The [Chapter 2 solutions](docs/digital-electronics-number-systems.pdf) contain 50 worked answers on number representations, binary arithmetic, parity, Hamming codes, and cyclic redundancy checks. The English edition preserves the recorded answer order and includes the [editable Typst source](docs/digital-electronics-number-systems.typ).

The [Chapter 3 solutions](docs/digital-electronics-logic-gates.pdf) explain 57 answers on gate behavior, logic symbols, timing diagrams, and logic families. The [Typst source](docs/digital-electronics-logic-gates.typ) is editable. The chapter notes preserve the student's answers and explanations and refer readers to the course assignment for the associated figures.

The [three-bit state tables](docs/sequential-logic/Digital-Electronics-Sequential-Logic.pdf) compare D and JK feedback circuits. The [source and test](docs/sequential-logic/) cover all eight inputs for each circuit. These are separate exercises from the four-bit controller.

## Reproduce the checks

Run these checks with Git, Node.js 18 or later, and Python 3.10 or later. No extra libraries are needed for the logic checks.

```powershell
git clone https://github.com/lhlizdabezt/DienTuSo.git
Set-Location .\DienTuSo
python scripts/check_wiring.py
python scripts/test_wiring.py
python docs/sequential-logic/verify_states.py
node .\tools\circuitjs-local\verify-seminar-logic.js
```

The Python wiring check reads the [final schematic](simulation/roundabout-final-circuit.txt), joins wires at their endpoints and traces the J, K, and lamp inputs. It expects this drawing's symbol sizes, orientation, and LED positions. The four flip-flops share the selector output. For each state it checks the next state and 12 LED drive levels, giving 16 transitions and 192 binary comparisons. The table uses R, Y, and G for red, yellow, and green. The test suite runs once on the submitted drawing and once on each of five deliberately altered copies in memory.

The Node.js model checks the equations independently of the drawing. It should print the following three lines.

```text
PASS: 10 valid state transitions follow the 4-1-4-1 sequence.
PASS: 6 unused states recover to their documented targets in one clock edge.
PASS: the exact A/C and B/D lamp pair matches for all 16 decoder inputs.
```

Open the final simulation on Windows:

```powershell
.\start-circuitjs-seminar.cmd
```

Alternatively, open CircuitJS and import [`simulation/roundabout-final-circuit.txt`](simulation/roundabout-final-circuit.txt).

Regenerate the repository visuals:

```powershell
python -m pip install -r .\requirements.txt
python .\scripts\generate_report_figures.py
python .\scripts\render_assets.py
```

Download the editable report from the [latest release](https://github.com/lhlizdabezt/DienTuSo/releases/latest) and pass its path to the report check.

```powershell
python .\scripts\qa_roundabout_docx.py "C:\path\to\Roundabout-Traffic-Light-Controller-Report.docx"
```

## Repository map

```text
assets/
  seminar/                    Final diagrams and hardware photographs
docs/
  video-narration.md          Compact and extended demonstration scripts
  sequential-logic/           Three-bit exercises and tests
  wiring.pdf                  CircuitJS connection check
  digital-electronics-*.pdf  Chapter solutions and independent worked examples
  digital-electronics-*.typ  Editable Typst source for each guide
simulation/
  roundabout-final-circuit.txt  Importable CircuitJS source
  roundabout-final-link.txt     Hosted CircuitJS launch URL
scripts/                      Figure generation, visual rendering, and QA tools
tools/circuitjs-local/
  verify-seminar-logic.js     Deterministic counter and decoder verification
requirements.txt              Pinned Python dependencies for visuals and DOCX QA
RELEASE_NOTES.md              Version history and release scope
```

## Academic context

| Field | Detail |
|---|---|
| Course | Digital Electronics, ETC00002 |
| Class | 25DTV_DKD3 |
| Academic year | 2025-2026 |
| Instructor | Dr. Bui Trong Tu |
| Team | Luong Hai Long and Doan Minh Nhat |
| Institution | Faculty of Electronics and Telecommunications, VNUHCM - University of Science |

## Release deliverables

The [latest release](https://github.com/lhlizdabezt/DienTuSo/releases/latest) contains the 43-page seminar report as a searchable PDF and an editable Word document, the seven-slide PowerPoint presentation, a source archive, and SHA-256 checksums. The report documents the counter state table, minimized Boolean equations, simulation, and bench checks. The [recorded demonstration](https://youtu.be/cp_W2NxVCSE) shows the automatic and manual clock modes.

## Frequently asked questions

### Why are there ten states in a four-bit counter?

The design allocates four counts to each green phase and one count to each yellow phase. The resulting 4-1-4-1 schedule requires ten states, while four flip-flops provide the necessary state capacity.

### What does manual mode do?

The selector replaces the free-running oscillator path with a gated manual-step path. This allows a reviewer to advance and inspect one state at a time without changing the counter logic.

### How is conflicting green prevented?

A/C green requires `Q3 = 1` and B/D green requires `Q3 = 0`. The two conditions exclude each other in every stable state. This argument leaves switching transients and propagation delays untested.

### Where are the complete report and video?

Use the [latest GitHub release](https://github.com/lhlizdabezt/DienTuSo/releases/latest) for downloadable files and the [YouTube demonstration](https://youtu.be/cp_W2NxVCSE) for a browser-based review.

## Author contact

**Luong Hai Long** - Electronics and Telecommunications Engineering student, VNUHCM - University of Science

| Channel | Link |
|---|---|
| Work email | [luonghailong.work@gmail.com](mailto:luonghailong.work@gmail.com) |
| Telephone | [+84 988 114 708](tel:+84988114708) |
| WhatsApp and Zalo | [WhatsApp](https://wa.me/84988114708) and [Zalo](https://zalo.me/84988114708) |
| LinkedIn | [linkedin.com/in/lhlizdabezt](https://www.linkedin.com/in/lhlizdabezt) |
| Facebook | [facebook.com/wageseadrake](https://www.facebook.com/wageseadrake) |
| Instagram | [instagram.com/lhlizdabezt](https://www.instagram.com/lhlizdabezt) |
| YouTube | [youtube.com/@lhlizdabezt](https://www.youtube.com/@lhlizdabezt) |
| TikTok | [tiktok.com/@wageseadrake](https://www.tiktok.com/@wageseadrake) |
| GitHub profile | [github.com/lhlizdabezt](https://github.com/lhlizdabezt) |
