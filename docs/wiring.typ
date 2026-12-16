#set document(title: "CircuitJS wiring check for a ten-state controller")
#set page(paper: "a4", margin: (x: 19mm, y: 18mm))
#let navy = rgb("102b37")
#let teal = rgb("12675e")
#set text(font: "New Computer Modern", size: 12pt, lang: "en", region: "US", fill: navy, hyphenate: false)
#set par(leading: 0.62em, spacing: 0.8em)
#let label(body) = text(font: "Arial", size: 9pt, weight: "bold", fill: teal, body)
#show heading.where(level: 2): it => block(above: 14pt, below: 8pt)[#text(font: "Arial", size: 12pt, weight: "bold", fill: navy, it.body)]
#label[ETC00002   /   DIGITAL ELECTRONICS] #h(1fr) #label[ROUNDABOUT CONTROLLER]
#line(length: 100%, stroke: 0.75pt + teal)
#text(size: 23pt, weight: "bold")[From wiring to state transitions]

Four JK flip-flops store a state $Q_3 Q_2 Q_1 Q_0$. Ten states form a cycle. The other six lead back to that cycle after one clock edge. The test reads the team's CircuitJS drawing, traces the J and K inputs, and checks each signal head against the schedule.

== One cycle
#table(
  columns: (1fr, 1.4fr, 1.4fr, 1fr, 1fr), align: (left, center, center, center, center),
  stroke: (rest: none, bottom: 0.4pt + rgb("b4c6c9")), inset: 7pt,
  fill: (_,y) => if y == 0 {rgb("e0efee")},
  table.header([*States*],[*A and C*],[*B and D*],[*Counts*],[*Next phase*]),
  [8 to 11], [Green], [Red], [4], [12],
  [12], [Yellow], [Red], [1], [0],
  [0 to 3], [Red], [Green], [4], [4],
  [4], [Red], [Yellow], [1], [8],
)
The last column gives the first state of the following phase. The equation $Q^+ = J overline(Q) + overline(K) Q$ uses Boolean AND for multiplication and OR for addition.

== Example recovery from state 5
For $0101$, the four input pairs $(J,K)$ in bit order from 3 to 0 are $(1,1)$, $(0,1)$, $(1,1)$, and $(0,1)$. Bits 3 and 1 toggle from 0 to 1. Bits 2 and 0 reset to 0. The result is $1010$, or state 10. This table covers the other unused inputs as well.

#table(
  columns: (1.3fr, 1.3fr, 1.3fr, 1.3fr), align: (left, center, center, center),
  stroke: (rest: none, bottom: 0.4pt + rgb("b4c6c9")), inset: 7pt,
  fill: (_,y) => if y == 0 {rgb("e0efee")},
  table.header([*Initial state*],[*A and C*],[*B and D*],[*Next state*]),
  [5 or 6], [Red], [Yellow], [10],
  [7], [Red], [Yellow], [8],
  [13 or 14], [Yellow], [Red], [2],
  [15], [Yellow], [Red], [0],
)

== What happens at a lamp pin?
At state 5, $Q_3 = 0$ and $Q_2 = 1$. The yellow input for B and D is $overline(Q_3) Q_2 = 1$, and the red input for A and C is $overline(Q_3) = 1$. At state 10 the top two bits are 10, so A and C turn green while B and D turn red.

== Reproduce the check
From the #link("https://github.com/lhlizdabezt/DienTuSo")[#underline[project directory]], run #text(font: "Consolas", size: 10pt)[python scripts/check_wiring.py]. The output lists each state, its successor, and both lamp colors. All 16 transitions and 192 LED drive comparisons passed for the final drawing. Each row represents one settled input. The check assumes an ideal clock edge and excludes the oscillator, switch bounce, and gate delays.

#label[Course project by Luong Hai Long and Doan Minh Nhat]
