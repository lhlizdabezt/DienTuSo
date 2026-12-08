#set document(title: "Chapter 3 — Logic Gates and Logic Families", author: "Luong Hai Long")
#set page(
  paper: "a4",
  margin: (x: 20mm, y: 16mm),
  numbering: "1",
)
#set text(font: "New Computer Modern", size: 10.7pt, lang: "en", region: "US")
#set par(leading: 0.58em)
#set heading(numbering: none)

#let solutions(rows) = table(
  columns: (12mm, 16mm, 1fr),
  inset: (x: 6pt, y: 4.2pt),
  align: (center, center, left),
  stroke: (x: none, y: 0.3pt + luma(210)),
  fill: (_, y) => if y == 0 { luma(236) },
  table.header([*Item*], [*Answer*], [*Reasoning*]),
  ..rows.map(row => (str(row.at(0)), row.at(1), row.at(2))).flatten(),
)

= Chapter 3 — Logic Gates and Logic Families

*Luong Hai Long* \
ETC00002 Digital Electronics, University of Science, Vietnam National University Ho Chi Minh City

These notes preserve the 57 recorded answers from the May 2026 Digital Electronics coursework. They explain basic gates, logic symbols, timing diagrams, and logic families. Numbering follows the original chapter assignment.

Use the chapter assignment to identify any referenced waveform or symbol. T and F indicate true and false.

== Gate behavior

#solutions((
  (1, "T", "The inverter complements its input. A LOW input produces a HIGH output."),
  (2, "F", "Series switches implement AND because both switches must close. Parallel switches implement OR."),
  (3, "T", "An AND output is HIGH only when all inputs are HIGH."),
  (4, "F", "One LOW input is sufficient to make an AND output LOW."),
  (5, "F", "The word 001 contains LOW inputs, so a three-input AND gate produces LOW."),
  (6, "T", "The HIGH bit in 001 makes the OR output HIGH."),
  (7, "T", "An OR gate produces HIGH when at least one input is HIGH."),
  (8, "F", "The OR output is LOW only for the all-LOW input combination."),
  (9, "F", "A NAND output is HIGH whenever at least one input is LOW, including 00."),
  (10, "T", "NAND complements AND and is LOW only for the all-HIGH combination."),
  (11, "F", "A NOR gate goes LOW whenever any input is HIGH."),
  (12, "F", "The NOR output is HIGH only for the all-LOW combination."),
  (13, "T", "The AND of 001 is LOW. Complementing it gives a HIGH NAND result."),
  (14, "T", "The OR of 001 is HIGH. Complementing it gives a LOW NOR result."),
  (15, "F", "A two-input XOR produces HIGH for unequal inputs."),
  (16, "T", "A two-input XNOR produces HIGH for equal inputs."),
  (17, "T", "The bubble on a logic terminal indicates inversion."),
))

#pagebreak()

== Symbols, truth tables, and timing

#solutions((
  (18, "B", "A D-shaped symbol without an inversion bubble represents the AND function."),
  (19, "B", "The IEC rectangular AND symbol uses an ampersand."),
  (20, "A", "The curved input boundary and pointed output identify the distinctive OR symbol."),
  (21, "A", "The IEC designation of at least one active input represents OR."),
  (22, "D", "Adding an output inversion bubble to AND produces a NAND symbol."),
  (23, "B", "An inversion bubble on the IEC OR output identifies NOR."),
  (24, "B", "An inversion bubble on the rectangular IEC AND output identifies NAND."),
  (25, "B", "Complementing the distinctive OR symbol at its output produces NOR."),
  (26, "D", "With two inputs, the exactly-one condition is XOR."),
  (27, "C", "Inverting the exactly-one condition for two inputs yields XNOR."),
  (28, "C", "The triangle followed by an output bubble identifies an inverter."),
  (29, "A", "For input order 00, 01, 10, 11, the output sequence 0, 0, 0, 1 identifies AND."),
  (30, "B", "The output sequence 0, 1, 1, 1 identifies OR in that same input order."),
  (31, "D", "The output sequence 1, 1, 1, 0 identifies NAND."),
  (32, "C", "The output sequence 1, 0, 0, 0 identifies NOR."),
  (33, "A", "The XNOR output sequence is 1, 0, 0, 1 because the two equal rows are 00 and 11."),
  (34, "A", "The observed HIGH intervals coincide with the overlap of the two input pulses, which identifies AND."),
  (35, "C", "The output is the complement of the AND waveform, so the gate is NAND."),
  (36, "B", "Either high input holds the output high. After B falls, the output follows A, identifying OR."),
  (37, "B", "The output is high only during intervals with both inputs LOW, identifying NOR."),
  (38, "B", "The output is high only while the inputs differ, identifying XOR."),
  (39, "D", "The output is high only while the inputs agree, identifying XNOR."),
))

#pagebreak()

== Logic families and programmable logic

#solutions((
  (40, "B", "The 54-series part in the comparison is rated for a wider temperature range than its corresponding 74-series part."),
  (41, "A", "HCT inputs use TTL-compatible switching thresholds. Compare the exact pinout, ratings, and drive capability before substituting devices."),
  (42, "A", "The average current is 0.10 times 10 mA plus 0.90 times 20 mA, or 19 mA. A 12 V supply then delivers 228 mW on average."),
  (43, "C", "A nominal fan-out of ten applies to the standard TTL case in this exercise. Use the actual input and output current limits in a design."),
  (44, "B", "A hex inverter contains six inverter elements."),
  (45, "C", "The sum output of a half-adder is the XOR of the input bits."),
  (46, "D", "A HIGH output with a demonstrably LOW AND input points to a possible stuck-high fault. Also verify pin mapping, wiring, and supply."),
  (47, "A", "A floating bipolar TTL input tends to read HIGH. Give unused inputs a defined state in an actual circuit."),
  (48, "D", "A floating CMOS input can pick up noise and produce an undefined logic state. Tie it to a valid level according to the data sheet."),
  (49, "D", "An electrically erasable CMOS GAL can be erased and reprogrammed."),
  (50, "B", "Product terms combine inputs in an AND array. The OR plane combines them into sum-of-products expressions."),
  (51, "B", "RAM is a memory device. PLA, PROM used as logic, and GAL are the relevant simple programmable logic choices in this comparison."),
  (52, "B", "A PLA provides programmable AND and OR arrays. A conventional PAL provides a programmable AND array and a fixed OR array."),
  (53, "B", "HDL stands for hardware description language."),
  (54, "B", "An HDL describes digital structure and behavior, including concurrent operations and simulation time."),
  (55, "C", "A VHDL entity declaration defines a design unit's interface, including its ports."),
  (56, "B", "A VHDL architecture defines the design unit's structure or behavior."),
  (57, "A", "A fixed-function logic IC implements a function set by its design."),
))
