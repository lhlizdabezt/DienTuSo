#set document(title: "Sequential Logic | Three-Bit State Transitions", author: "Luong Hai Long")
#set page(paper: "a4", margin: (x: 19mm, y: 17mm))
#set text(font: "New Computer Modern", size: 12pt, lang: "en", region: "US", fill: rgb("172d3d"))
#set par(leading: .71em, spacing: .83em)
#let teal = rgb("145c5a")
#let navy = rgb("18384d")
#let label(body) = text(font: "Arial", size: 9pt, weight: "bold", fill: teal, body)
#show heading.where(level: 2): it => block(above: 16pt, below: 9pt)[#text(font: "Arial", size: 12pt, weight: "bold", fill: navy, it.body)]
#label[ETC00002   /   DIGITAL ELECTRONICS] #h(1fr) #label[LUONG HAI LONG]
#line(length: 100%, stroke: .75pt + teal)
#text(size: 22pt, weight: "bold")[Three-bit state transitions]

Three flip-flops can encode eight states. The feedback logic determines which states repeat. Both circuits use the bit order $Q_2 Q_1 Q_0$. Read all inputs just before the active clock edge and update the three bits together. A superscript $+$ denotes the next state.

== D flip-flops with feedback
Each flip-flop copies its D input. The two lower bits shift one position to the left, and a NAND gate supplies the new low bit.
$ Q_2^+ = Q_1, quad Q_1^+ = Q_0, quad Q_0^+ = overline(Q_2 Q_0). $
Starting at 000, the circuit follows $000 arrow.r 001 arrow.r 011 arrow.r 111 arrow.r 110 arrow.r 101 arrow.r 010 arrow.r 101$. Once it reaches 101, the circuit alternates between 101 and 010.

== JK flip-flops in a modulo-6 counter
For each bit, apply $Q^+ = J overline(Q) + overline(K) Q$, where multiplication means AND and addition means OR. Use the following inputs.
$ J_2 = 1, quad K_2 = overline(Q_0), quad J_1 = Q_2, quad K_1 = overline(Q_0) + overline(Q_2), $
$ J_0 = 1, quad K_0 = Q_1 Q_2 + overline(Q_1) overline(Q_2). $
At 011, the JK pairs from the high bit to the low bit are (1, 0), (0, 1), and (1, 0). They set, reset, and set their respective outputs, giving 101.

== Complete transition table
#let bit(s) = text(font: "Consolas", size: 11.2pt, s)
#table(
  columns: (1fr, 1fr, 1fr, 1.32fr), align: center + horizon,
  stroke: none, inset: (x: 4pt, y: 6pt),
  fill: (x, y) => if y == 0 {navy} else if calc.odd(y) {rgb("edf4f5")},
  ..("Present state", "Next D state", "Next JK state", "JK transition").map(s => text(font: "Arial", weight: "bold", fill: white, size: 9pt, s)),
  ..(
    ("000", "001", "101", "Enter cycle"),
    ("001", "011", "100", "In cycle"),
    ("010", "101", "101", "Enter cycle"),
    ("011", "111", "101", "In cycle"),
    ("100", "001", "011", "In cycle"),
    ("101", "010", "111", "In cycle"),
    ("110", "101", "001", "In cycle"),
    ("111", "110", "110", "In cycle"),
  ).map(row => (bit(row.at(0)),bit(row.at(1)),bit(row.at(2)),text(size: 11pt,row.at(3)))).flatten()
)
The six-state cycle is $001 arrow.r 100 arrow.r 011 arrow.r 101 arrow.r 111 arrow.r 110 arrow.r 001$. Both unused states reach 101 after one edge. The ideal counter recovers from any initial state.

#line(length: 100%, stroke: .6pt + teal)
#text(font: "Arial", size: 9pt)[*Verification.* Run #raw("python verify_states.py") to check all 16 transitions. This exercise covers logical states only. The four-bit roundabout controller has a separate ten-state design.]
