"""Check the final CircuitJS export against the four-phase seminar schedule.

This is a connectivity check for this drawing, using ideal, settled Boolean
levels. The analog clock and selector are outside the model.
"""
from pathlib import Path
from xml.etree import ElementTree as ET

CIRCUIT = Path(__file__).resolve().parents[1] / "simulation/roundabout-final-circuit.txt"

# State is Q3 Q2 Q1 Q0 from the leftmost JK package to the rightmost.
# Each row gives the specified successor, then A/C and B/D colors.
SCHEDULE = (
    (1, "R", "G"), (2, "R", "G"), (3, "R", "G"), (4, "R", "G"),
    (8, "R", "Y"), (10, "R", "Y"), (10, "R", "Y"), (8, "R", "Y"),
    (9, "G", "R"), (10, "G", "R"), (11, "G", "R"), (12, "G", "R"),
    (0, "Y", "R"), (2, "Y", "R"), (2, "Y", "R"), (0, "Y", "R"),
)
# LED anode columns in the submitted schematic. A/C is the horizontal pair.
PAIR = {272: "AC", 704: "AC", 368: "BD", 608: "BD"}
COLOR = {(1, 0, 0): "R", (1, 1, 0): "Y", (0, 1, 0): "G"}


def points(element):
    x, y, u, v = map(int, element.attrib["x"].split())
    return (x, y), (u, v)


def nets(circuit):
    """Join wire endpoints and named nodes. A crossing alone is not a junction."""
    parent = {}

    def net(p):
        while p in parent:
            p = parent[p]
        return p

    def join(a, b):
        a, b = net(a), net(b)
        if a != b:
            parent[b] = a

    for wire in circuit.findall("w"):
        join(*points(wire))
    for label in circuit.findall("ln"):
        join(label.attrib["te"], points(label)[0])
    for ground in circuit.findall("g"):
        join("GND", points(ground)[0])
    for rail in circuit.findall("R"):
        if rail.get("wf") == "0" and float(rail.get("maxv")) == 5:
            join("VCC", points(rail)[0])
    return net


def check(circuit):
    net = nets(circuit)
    flipflops = sorted(points(ff)[0] for ff in circuit.findall("JKFlipFlop"))
    if len(flipflops) != 4 or len(circuit.findall("mux")) != 1:
        raise ValueError("Expected four JK flip-flops and one clock selector")
    # The unrotated symbols in this drawing use a 32-unit grid.
    mx, my = points(circuit.find("mux"))[0]
    clock = net((mx + 96, my))
    if any(net((x, y + 32)) != clock for x, y in flipflops):
        raise ValueError("A clock pin is disconnected from the selector")

    # Five two-input AND gates are downstream of the selector region.
    gates = []
    for gate in circuit.findall("And"):
        (x, y), out = points(gate)
        if x > mx + 96 and y < 0:
            gates.append((net((x, y - 16)), net((x, y + 16)), net(out)))
    if len(gates) != 5:
        raise ValueError("Expected one counter gate and four decoder gates")

    lamps = {}
    for led in circuit.findall("LED"):
        anode, cathode = points(led)
        color = COLOR[tuple(int(led.get(k)) for k in ("cr", "cg", "cb"))]
        column = anode[0]
        if net(cathode) != net("GND"):
            raise ValueError(f"Floating return on lamp at {anode}")
        if (column, color) in lamps or column not in PAIR:
            raise ValueError(f"Unexpected lamp at {anode}")
        lamps[column, color] = net(anode)
    if len(lamps) != 12:
        raise ValueError("Expected four three-color signal heads")

    for state, (successor, ac, bd) in enumerate(SCHEDULE):
        levels = {}

        def drive(pin, value):
            if pin in levels or pin == clock:
                raise ValueError(f"Multiple drivers at {pin}")
            levels[pin] = value

        drive(net("VCC"), 1)
        drive(net("GND"), 0)
        bits = [int(bit) for bit in f"{state:04b}"]
        for (x, y), q in zip(flipflops, bits):
            drive(net((x + 96, y)), q)
            drive(net((x + 96, y + 64)), 1 - q)
        for a, b, out in gates:
            drive(out, levels[a] & levels[b])

        next_state = 0
        for (x, y), q in zip(flipflops, bits):
            j, k = levels[net((x, y))], levels[net((x, y + 64))]
            # JK truth table in order 00, 01, 10, 11.
            next_state = 2 * next_state + (q, 0, 1, 1 - q)[2 * j + k]
        if next_state != successor:
            raise ValueError(f"State {state} advances to {next_state}, expected {successor}")
        for (column, color), pin in lamps.items():
            expected = ac if PAIR[column] == "AC" else bd
            if levels[pin] != (color == expected):
                raise ValueError(f"State {state}, column {column}: expected {expected} only")
        yield state, next_state, ac, bd


if __name__ == "__main__":
    print("state,next,ac,bd")
    for row in check(ET.parse(CIRCUIT).getroot()):
        print(*row, sep=",")
