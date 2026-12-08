#set document(title: "Chapter 1 — Digital Concepts", author: "Luong Hai Long")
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

= Chapter 1 — Digital Concepts

*Luong Hai Long* \
ETC00002 Digital Electronics, University of Science, Vietnam National University Ho Chi Minh City

These notes preserve the 75 recorded answers from the May 2026 Digital Electronics coursework and explain the signal, logic, and packaging concepts behind them. Numbering follows the original chapter assignment.

Use the chapter assignment to identify any referenced waveform or symbol. T and F indicate true and false.

== Signals and digital logic

#solutions((
  (1, "T", "An analog signal can take a continuous range of amplitudes."),
  (2, "T", "A sine wave varies continuously in amplitude and is a standard example of an analog signal."),
  (3, "T", "Discrete levels make digital data easier to regenerate, store, process, and encode. Noise immunity depends on adequate logic margins."),
  (4, "F", "Mechatronics combines mechanical and electronic subsystems, often with sensors, software, and automatic control."),
  (5, "F", "The decimal system has ten symbols, from 0 to 9."),
  (6, "T", "Binary uses two symbols, 0 and 1, represented by two logic states in a digital circuit."),
  (7, "T", "A periodic waveform repeats after a fixed time interval."),
  (8, "T", "Digital circuits interpret voltage ranges as LOW and HIGH. Actual transitions have finite duration."),
  (9, "T", "Pulse amplitude is the voltage difference between the two signal levels."),
  (10, "T", "A clock provides a time reference for state changes and coordinated sampling."),
  (11, "F", "The clock provides timing information. The data path carries the bits that represent values or symbols."),
  (12, "T", "A serial link sends the bits of a word in time sequence."),
  (13, "F", "A parallel interface transmits multiple bits concurrently over separate signal paths."),
  (14, "T", "A two-input AND gate goes HIGH only when both inputs are HIGH."),
  (15, "T", "Any LOW input forces an AND output LOW."),
  (16, "T", "Any HIGH input makes an OR output HIGH."),
  (17, "T", "All inputs must be LOW for the OR output to be LOW."),
  (18, "T", "An inverter produces the complement of the input state."),
  (19, "T", "An encoder maps information to a code. A decoder interprets a code or activates the corresponding outputs."),
  (20, "T", "A multiplexer selects one input. Sequencing its select lines can serialize a parallel word."),
  (21, "F", "Mux abbreviates multiplexer. Demux abbreviates demultiplexer."),
  (22, "T", "A flip-flop stores one bit and forms a building block of registers."),
  (23, "T", "A dual in-line package has two parallel rows of leads. The example is the through-hole style."),
  (24, "T", "A plastic leaded chip carrier uses J-shaped leads around four sides."),
  (25, "T", "The flat-pack shown in the coursework is a surface-mount package."),
  (26, "F", "An FPGA contains a configurable interconnect and configurable logic resources."),
))

#pagebreak()

== Conversion, waveforms, and data transfer

#solutions((
  (27, "C", "An analog-to-digital converter maps an analog input to digital codes by sampling and quantization."),
  (28, "A", "A digital-to-analog converter maps a digital code to an analog output level."),
  (29, "B", "A CD stores audio digitally. A DAC supplies an analog signal for the amplification and speaker stages."),
  (30, "D", "The illustrated pulse goes LOW during its active interval. Under the stated negative-logic convention, LOW represents 1."),
  (31, "D", "Rise time describes the transition from the low level to the high level."),
  (32, "A", "The leading edge of a positive pulse is its rising edge."),
  (33, "C", "The trailing edge of a positive pulse is its falling edge."),
  (34, "A", "The pulse width is the interval between the leading and trailing edges, measured at a consistent threshold."),
  (35, "A", "Fall time describes the transition from the high level to the low level."),
  (36, "B", "Measure the period from a reference point on one cycle to the equivalent point on the next cycle."),
  (37, "D", "A periodic digital waveform repeats and can be described by its high and low intervals."),
  (38, "D", "An idealized rectangular waveform changes levels instantaneously. Physical edges have finite transition times."),
  (39, "C", "A period of 40 microseconds gives a frequency of 25 kHz."),
  (40, "A", "Dividing the 10-unit pulse width by the 90-unit period gives a duty cycle of about 11.1%."),
  (41, "D", "A positive-going pulse starts with a LOW-to-HIGH transition."),
  (42, "B", "The high interval occupies about one fifth of the cycle, giving a duty cycle near 20%."),
  (43, "B", "A negative-going pulse starts with a HIGH-to-LOW transition."),
  (44, "B", "The positive pulse ends with the HIGH-to-LOW transition."),
  (45, "B", "The low-going pulse ends when the signal returns HIGH."),
  (46, "B", "The first marked interval measures a voltage difference from the baseline, which is the amplitude."),
  (47, "B", "The next marked interval is the rising transition. A common measurement uses the 10% and 90% levels."),
  (48, "D", "The interval between the reference points on the rising and falling edges is the pulse width."),
  (49, "C", "The last marked transition is the fall time."),
  (50, "C", "A stream transmitted one bit after another uses serial data transfer."),
))

#pagebreak()

== Logic functions and programmable devices

#solutions((
  (51, "A", "The distinctive AND symbol has a flat input side and a rounded output side."),
  (52, "D", "The distinctive OR symbol has a curved input side and a pointed output side."),
  (53, "A", "The triangle with an inversion bubble at the output denotes a NOT gate."),
  (54, "D", "All inputs must be HIGH for an AND output to be HIGH."),
  (55, "A", "A single LOW input forces the AND output LOW."),
  (56, "A", "At least one input must be HIGH for the OR output to be HIGH."),
  (57, "C", "An OR output is LOW only when every input is LOW."),
  (58, "A", "A digital comparator can indicate equality between the input values."),
  (59, "B", "An encoder maps input states or information to a defined code."),
  (60, "C", "A decoder maps a code to its interpreted output states."),
  (61, "B", "A demultiplexer routes one input to a selected output. Serial-to-parallel storage additionally needs state across selection intervals."),
  (62, "B", "Multiplexing selects among data paths. Binary arithmetic operates on the represented values."),
  (63, "B", "The multiplexer selects one of several inputs. The demultiplexer routes an input to one of several outputs."),
  (64, "C", "An array of flip-flops stores a multi-bit word in a register."),
  (65, "A", "The small-outline integrated circuit has two rows of outward-bent gull-wing leads."),
  (66, "B", "The plastic leaded chip carrier has four sides of J-shaped leads."),
  (67, "C", "The leadless ceramic chip carrier uses contacts along its perimeter without protruding leads."),
  (68, "A", "With the package viewed from above and oriented by its index mark, the indicated DIP terminal is pin 5."),
  (69, "B", "Starting from the PLCC package's marked first pin and following its top-view numbering identifies pin 17."),
  (70, "B", "The leadless ceramic chip carrier uses perimeter contacts in place of protruding leads."),
  (71, "B", "The DIP in this comparison is through-hole. PLCC, flat-pack, and SOIC are the surface-mount choices."),
  (72, "A", "Design entry records the intended hardware as schematics, logic equations, or an HDL description."),
  (73, "D", "After compiling the design and generating the configuration data, load it into the target device."),
  (74, "C", "Synthesis transforms the hardware description into a netlist for implementation."),
  (75, "A", "An industrial robot illustrates mechatronics through its mechanisms, sensors, and electronic control system."),
))
