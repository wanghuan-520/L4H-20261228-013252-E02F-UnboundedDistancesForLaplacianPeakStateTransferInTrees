"""Verify the balanced depth-three example of Osborne–Houck Proposition 3.12."""
from fractions import Fraction
from math import prod


def add(a, b):
    return [x + y for x, y in zip(a + [0] * max(0, len(b) - len(a)),
                                  b + [0] * max(0, len(a) - len(b)))]


def multiply(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def characteristic(diagonal, upper, lower):
    older, last = [1], [-diagonal[0], 1]
    for d, u, ell in zip(diagonal[1:], upper, lower):
        older, last = last, add(multiply([-d, 1], last),
                                [-u * ell * c for c in older])
    return last


# L on level-constant functions. Each nonroot vertex has one parent.
from_root = (17, 26, 20)
quotient_diagonal = (17, 27, 21, 1)
character = characteristic(quotient_diagonal, [-b for b in from_root], [-1] * 3)
poles = (0, 15, 20, 31)
expected = [1]
for pole in poles:
    expected = multiply(expected, [-pole, 1])
assert character == expected

# The root-indicator is level-constant. The endpoint resolvent on this
# invariant subspace is -1 / character by the bidiagonal cofactor.
coefficients = [Fraction(-1, prod(theta - phi for phi in poles if phi != theta))
                for theta in poles]
assert all(c * (-1) ** theta > 0 for c, theta in zip(coefficients, poles))
order = 1 + 17 + 17 * 26 + 17 * 26 * 20
assert order == prod(poles[1:]) == 9300
print("distance", len(from_root), "order", order, "support", poles)
print("projector entries:", *(str(c) for c in coefficients))
print("peak time pi, amplitude:", sum(map(abs, coefficients)))
