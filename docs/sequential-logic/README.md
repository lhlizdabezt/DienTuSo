# Three-bit state transitions

This English study sheet draws on Luong Hai Long's digital electronics solutions for ETC00002. It compares a D flip-flop feedback circuit with a synchronous JK counter. Each example uses three flip-flops. The roundabout controller in the main project uses four.

## Check the table

1. Open Digital-Electronics-Sequential-Logic.pdf and start at any three-bit state.
2. Read the next state in one circuit's column. Find that state in the first column and repeat until a state recurs.
3. Run `python verify_states.py` with Python 3.9 or later. The program prints the present state, the next D state, and the next JK state. It checks all 16 results against the table using only the Python standard library.

The D circuit settles into a two-state cycle. The JK counter repeats after six clock edges. Its unused states, 000 and 010, both reach 101 in one step. These checks assume an ideal synchronous clock and omit propagation delays.

## Rebuild the PDF

Run `typst compile --creation-timestamp 1797336000 Digital-Electronics-Sequential-Logic.typ` with Typst 0.15.1. The original build used New Computer Modern, Arial, and Consolas. Different fonts or compiler versions may change the layout.
