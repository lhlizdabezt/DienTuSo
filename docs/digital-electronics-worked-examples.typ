#set document(title: "Digital Electronics Worked Examples", author: "Luong Hai Long")
#set page(paper: "a4", margin: (x: 22mm, y: 18mm), numbering: "1")
#set text(font: "New Computer Modern", size: 12pt, lang: "en", region: "US")
#set par(justify: false, leading: 0.68em)
#set heading(numbering: "1.")
#show heading.where(level: 1): set text(size: 13pt, weight: "bold")
#show heading.where(level: 2): set text(size: 11pt, weight: "bold")
#show figure.caption: set text(size: 10pt)

#align(center)[
  #text(size: 20pt, weight: "bold")[Digital Electronics Worked Examples] \
  #v(2pt)
  Luong Hai Long \
  ETC00002 Digital Electronics, VNUHCM - University of Science
]

These examples develop three topics from my May 2026 coursework: pulse timing, binary number representations, and logic gates. They use fresh values and truth tables for independent study. The #link("https://github.com/lhlizdabezt/DienTuSo")[roundabout controller project] applies the same concepts to a sequential circuit.

= Pulse timing

A periodic clock stays high for 2 ms and low for 6 ms. Its period is 8 ms, its frequency is 125 Hz, and its duty cycle is 25%. Use the same threshold to determine the start and end of the high interval. Rise and fall times describe the transitions themselves and use the voltage thresholds specified for the measurement.

$ T = t_"H" + t_"L" = 8 "ms" quad
  f = 1 / T = 125 "Hz" quad
  D = (t_"H" / T) times 100% = 25% $

= Number systems and binary codes

== Four-bit signed addition

Add $+6$ and $+3$ with four-bit two's-complement encoding. The bit patterns `0110` and `0011` sum to `1001`. The result pattern represents $-7$, although the mathematical result is $+9$. The signed range is $-8$ through $+7$, so this operation overflows. The carry out is zero. In signed addition, overflow occurs when the operands have the same sign and the stored result has the opposite sign.

== Binary, binary-coded decimal, and Gray code

Decimal 29 is `11101` in straight binary. Its 8421 binary-coded decimal (BCD) representation is `0010 1001` because each digit occupies its own four-bit field. Applying $g = b xor (b >> 1)$ to `11101` gives reflected Gray code `10011`, where `>>` means a logical right shift. Decimal 30 maps to `10001`, which differs from the preceding Gray value in one bit.

#figure(
  table(
    columns: (1fr, 1fr, 1.3fr, 1.1fr),
    inset: 7pt,
    align: center,
    table.header([Decimal], [Binary], [8421 BCD], [Gray code]),
    [29], [`11101`], [`0010 1001`], [`10011`],
    [30], [`11110`], [`0011 0000`], [`10001`],
  ),
  kind: table,
  caption: [Two adjacent decimal values represented with three binary encodings.],
)

The BCD encoding of 29 contains three `1` bits. An even parity scheme appends a `1` to make the total even. A receiver using this one-bit check detects any odd number of bit flips.

#pagebreak()

= Logic gates and interface checks

== XOR from AND, OR, and NOT

Write the minterms for the two input cases where the bits differ. Their OR gives the exclusive-OR function.

$ A xor B = overline(A) B + A overline(B) $

#figure(
  table(
    columns: (1fr, 1fr, 1fr, 1fr, 1.2fr),
    inset: 7pt,
    align: center,
    table.header([$A$], [$B$], [$overline(A) B$], [$A overline(B)$], [$A xor B$]),
    [0], [0], [0], [0], [0],
    [0], [1], [1], [0], [1],
    [1], [0], [0], [1], [1],
    [1], [1], [0], [0], [0],
  ),
  kind: table,
  caption: [Truth table for the two-minterm XOR implementation.],
)

== Worst-case voltage margins

Read maximum and minimum values from the driver and receiver data sheets at the intended supply voltage, temperature, and output current. The high margin compares the driver's minimum high level with the receiver's minimum high threshold. The low margin compares the receiver's maximum low threshold with the driver's maximum low level.

$ "NM"_"H" = V_"OH(min)" - V_"IH(min)" quad
  "NM"_"L" = V_"IL(max)" - V_"OL(max)" $

An illustrative driver guarantees at least 2.7 V when high and at most 0.4 V when low. A receiver requires at least 2.0 V high and accepts at most 0.8 V low. The margins are 0.7 V high and 0.4 V low. Verify current and loading limits separately. Terminate unused CMOS inputs at a defined logic level using the manufacturer's guidance.

== Applying Boolean reasoning to the controller

The project decoder pairs approaches A/C and B/D. With $Q_3$ as the most significant state bit, its green outputs are $G_"AC" = Q_3 overline(Q_2)$ and $G_"BD" = overline(Q_3) overline(Q_2)$. Their product contains $Q_3 overline(Q_3)$, so it evaluates to zero for every stable binary input. This verifies mutual exclusion in the Boolean model. Check the simulated circuit and physical prototype separately for switching behavior.
