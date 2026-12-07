#set document(title: "Digital Electronics | Number Systems, Operations, and Codes", author: "Luong Hai Long")
#set page(paper: "a4", margin: (x: 18mm, y: 16mm), numbering: "1")
#set text(font: "Times New Roman", size: 11pt, lang: "en", region: "US")
#set par(leading: 0.55em)

#let solutions(rows) = table(
  columns: (10mm, 17mm, 1fr),
  align: (center, center, left),
  inset: (x: 6pt, y: 4pt),
  stroke: 0.45pt + luma(195),
  table.header([*No.*], [*Answer*], [*Explanation*]),
  ..rows.flatten(),
)

= Digital Electronics

*Number Systems, Operations, and Codes* \
Luong Hai Long \
ETC00002 Digital Electronics, VNUHCM - University of Science \
May 2026 coursework

This English edition presents the explanations and calculations from my 50 Chapter 2 solutions. The numbering and answer letters follow the course worksheet. Each row records the calculation or rule used to check the answer.

== Positional notation and bit representation

#solutions((
  ([1], [False], [Decimal has ten digits, `0` through `9`. The value `10` uses two digits.]),
  ([2], [True], [Binary uses the digits `0` and `1`.]),
  ([3], [True], [Digital circuits use two logic states to represent and process binary data.]),
  ([4], [False], [For an integer conversion from decimal to binary, divide repeatedly by 2 and read the remainders in reverse order.]),
  ([5], [True], [$1011_2 = 1 times 2^3 + 0 times 2^2 + 1 times 2^1 + 1 times 2^0 = 11_10$.]),
  ([6], [True], [One's complement inverts each bit, so `10111` becomes `01000`.]),
  ([7], [False], [ASCII encodes characters for exchange. Gray code reduces ambiguity between adjacent position values.]),
))

== Unsigned arithmetic and complements

#solutions((
  ([8], [A], [The largest decimal digit is `9`.]),
  ([9], [A], [The `2` in `4256` occupies the hundreds place and contributes 200.]),
  ([10], [B], [The `6` in `42.56` occupies the hundredths place and contributes 0.06.]),
  ([11], [C], [Four unsigned bits represent integers from 0 through $2^4 - 1 = 15$.]),
  ([12], [D], [The decimal integer 100 requires 7 unsigned bits because $2^6 <= 100 <= 2^7 - 1$.]),
  ([13], [B], [$2^5 = 32$.]),
  ([14], [A], [$42_10 = 32 + 8 + 2 = 101010_2$.]),
  ([15], [D], [$1 + 0 = 1$ with no carry.]),
  ([16], [A], [$1 + 1 = 10_2$, so the sum bit is `0` and the carry bit is `1`.]),
  ([17], [A], [$10_2 + 11_2 = 101_2$.]),
  ([18], [A], [$0111_2 + 0001_2 = 1000_2$.]),
  ([19], [B], [$1 - 0 = 1$ with no borrow.]),
  ([20], [B], [$1 - 1 = 0$ with no borrow.]),
  ([21], [C], [$100_2 - 001_2 = 011_2 = 11_2$.]),
  ([22], [A], [$1100_2 - 0111_2 = 0101_2 = 101_2$.]),
  ([23], [A], [$101_2 - 11_2 = 010_2$.]),
  ([24], [D], [$11011_2 - 111_2 = 27 - 7 = 20 = 10100_2$.]),
  ([25], [B], [$1 times 0 = 0$.]),
  ([26], [A], [$1 times 1 = 1$.]),
  ([27], [C], [$11_2 times 11_2 = 3 times 3 = 9_10 = 1001_2$.]),
  ([28], [B], [$11_2 times 110_2 = 3 times 6 = 18_10 = 10010_2$.]),
  ([29], [A], [$1001_2 div 11_2 = 9 div 3 = 3_10 = 11_2$.]),
  ([30], [B], [$1000_2 div 0100_2 = 8 div 4 = 2_10 = 0010_2$.]),
  ([31], [A], [The one's complement of `101010` is `010101`.]),
  ([32], [B], [For the six-bit two's complement of `110110`, invert to obtain `001001` and add `1` to obtain `001010`.]),
))

== Signed numbers, codes, and error control

#solutions((
  ([33], [C], [A signed representation must encode the sign and the numerical value.]),
  ([34], [A], [Sign-magnitude format uses a sign bit followed by magnitude bits. In two's complement, the upper bit instead has a negative place weight.]),
  ([35], [C], [Adding two same-sign numbers in fixed-width two's complement overflows if the resulting sign is different.]),
  ([36], [A], [For same-sign addition, compare the result sign with the operand sign to detect overflow.]),
  ([37], [D], [Octal uses the digits `0` through `7`.]),
  ([38], [B], [The largest hexadecimal digit is `F`, which equals decimal 15.]),
  ([39], [A], [Group the binary word as `1100 1010 0011 0101`. The groups convert to `CA35` in hexadecimal.]),
  ([40], [A], [Convert hexadecimal `8B3F` one digit at a time to `1000 1011 0011 1111`.]),
  ([41], [B], [In 8421 binary-coded decimal (BCD), each digit is `0000` through `1001`. The group `1101` is invalid.]),
  ([42], [A], [The 8421 BCD representation of decimal `59.72` is `0101 1001 . 0111 0010`.]),
  ([43], [D], [Gray, ASCII, and BCD are encoding schemes. ARRL is the abbreviation for the American Radio Relay League.]),
  ([44], [D], [Adjacent values in reflected Gray code differ by one bit. Position encoders use this property to reduce transition ambiguity. Arithmetic normally uses a positional representation.]),
  ([45], [D], [ASCII is the character encoding among the listed choices.]),
  ([46], [C], [The BCD word for `438` is `0100 0011 1000`. It has four ones, so the appended odd-parity bit is `1`.]),
  ([47], [A], [The BCD word for `735` is `0111 0011 0101`. It has seven ones, so the appended even-parity bit is `1`.]),
  ([48], [A], [A cyclic redundancy check (CRC) computes a remainder by polynomial division over the binary field.]),
  ([49], [A], [A standard Hamming code can correct a single-bit error by using the syndrome to identify the bit position.]),
  ([50], [A], [A CRC detects transmission errors. Guaranteed detection of one-bit or two-bit errors depends on the generator polynomial and the protected word length.]),
))
