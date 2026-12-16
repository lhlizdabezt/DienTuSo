"""Exercise this drawing's connectivity checks with in-memory wiring faults."""
import unittest
from xml.etree import ElementTree as ET

from check_wiring import CIRCUIT, check


class WiringTests(unittest.TestCase):
    def setUp(self):
        self.circuit = ET.parse(CIRCUIT).getroot()

    def test_original(self):
        self.assertEqual(len(list(check(self.circuit))), 16)

    def disconnect(self, endpoints):
        wire = self.circuit.find(f"w[@x='{endpoints}']")
        self.assertIsNotNone(wire)
        self.circuit.remove(wire)

    def test_clock(self):
        self.disconnect("-608 -224 -656 -224")
        with self.assertRaisesRegex(ValueError, "clock pin"):
            list(check(self.circuit))

    def test_missing_return(self):
        self.disconnect("656 -320 656 -288")
        with self.assertRaisesRegex(ValueError, "Floating return"):
            list(check(self.circuit))

    def test_wrong_decoder_input(self):
        wire = self.circuit.find("w[@x='-448 -560 -320 -560']")
        wire.set("x", "-352 -480 -320 -560")
        with self.assertRaisesRegex(ValueError, "column"):
            list(check(self.circuit))

    def test_wrong_flipflop_input(self):
        wire = self.circuit.find("w[@x='-624 -256 -608 -256']")
        wire.set("x", "-864 -256 -608 -256")
        with self.assertRaisesRegex(ValueError, "advances"):
            list(check(self.circuit))

    def test_shorted_complements(self):
        ET.SubElement(self.circuit, "w", x="-1024 -256 -1024 -192")
        with self.assertRaisesRegex(ValueError, "Multiple drivers"):
            list(check(self.circuit))


if __name__ == "__main__":
    unittest.main()
