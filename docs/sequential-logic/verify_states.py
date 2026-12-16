"""Enumerate the synchronous three-bit examples with Python 3.9 or later."""

def d_step(state):
    q2, q1, q0 = state
    return q1, q0, 1 - (q2 & q0)


def jk_step(state):
    q2, q1, q0 = state
    excitations = ((1, 1 - q0), (q2, 1 - (q2 & q0)), (1, int(q1 == q2)))
    # Use the JK truth table directly. In order, hold, reset, set, toggle.
    return tuple((q, 0, 1, 1 - q)[2 * j + k] for q, (j, k) in zip(state, excitations))


def verify():
    rows = []
    for value in range(8):
        present = f"{value:03b}"
        state = tuple(map(int, present))
        d, jk = ("".join(map(str, step(state))) for step in (d_step, jk_step))
        rows.append((present, d, jk))
        print(present, d, jk)
    expected_d = "001 011 101 111 001 010 101 110".split()
    expected_jk = "101 100 101 101 011 111 001 110".split()
    if [(d, jk) for _, d, jk in rows] != list(zip(expected_d, expected_jk)):
        raise ValueError("A transition differs from the published table.")
    print("All 16 transitions match.")


if __name__ == "__main__":
    verify()
