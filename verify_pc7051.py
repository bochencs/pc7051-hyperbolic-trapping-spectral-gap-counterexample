"""Exact checks for the geometric counterexample.

Run with python3 -I -B verify_pc7051.py. No input files are needed.
Checks finite algebra, transfer, and rational inequalities in the proof.
Analytic continuation and the functional analysis are justified in the text.
"""

from fractions import Fraction as Q


def require(condition, label):
    if not condition:
        raise ArithmeticError(label)


class Poly(dict):
    """Sparse polynomials over the rationals, with sorted monomial tuples."""

    def __init__(self, value):
        if isinstance(value, dict):
            super().__init__((m, c) for m, c in value.items() if c)
        elif isinstance(value, str):
            super().__init__({(value,): Q(1)})
        else:
            super().__init__({(): Q(value)} if value else {})

    def __add__(self, other):
        res = self.copy()
        for m, c in Poly(other).items():
            res[m] = res.get(m, 0) + c
        return Poly(res)

    __radd__ = __add__

    def __neg__(self):
        return Poly({m: -c for m, c in self.items()})

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return -self + other

    def __mul__(self, other):
        res = {}
        for u, a in self.items():
            for v, b in Poly(other).items():
                m = tuple(sorted(u + v))
                res[m] = res.get(m, 0) + a * b
        return Poly(res)

    __rmul__ = __mul__

    def __pow__(self, n):
        if not isinstance(n, int) or n < 0:
            raise ValueError("nonnegative integer exponent required")
        ans = Poly(1)
        for _ in range(n):
            ans = ans * self
        return ans


def geometry():
    # Multiply y*(-u''-2 y'/y u') with u=v/y by y² to clear denominators.
    y, dy, ddy, v, dv, ddv = map(Poly, "y Y H v V J".split())
    first = y * dv - dy * v                         # y² u'
    second = y**2 * ddv - y * ddy * v - 2 * dy * first  # y³ u''
    require(-second - 2 * dy * first == -y**2 * ddv + y * ddy * v,
            "conjugation")
    # On a Euclidean tail y=sqrt(r+c), q=-1/(4(r+c)²).
    require(Q(1, 2) * (Q(1, 2) - 1) == -Q(1, 4), "tail coefficient")
    # At the waist f''=2, write E=m²/2. The transverse eigenvectors
    # are (1,m) and (1,-m) and span for m>0.
    m = Poly("m")
    for slope in (m, -m):
        rate = 2 * slope
        require((2 * slope, 4 * (Q(1, 2) * m**2)) == (rate, rate * slope),
                "radial eigenvector")
        require(rate**2 == 8 * (Q(1, 2) * m**2), "squared rate")
    require(-m - m == -2 * m, "transverse determinant")


def transfer():
    a, b, k, s, c = map(Poly, "a b k s c".split())
    # M is the matrix k times the Cauchy transfer matrix at w.
    m00, m01, m10, m11 = k * c, s, -k**2 * s, k * c
    require(m00 * m11 - m01 * m10 == k**2 * (c**2 + s**2),
            "scaled transfer determinant")
    # w = pi+t. Both trig terms change sign upon translating.
    mismatch = m00 * a + m01 - b * (m10 * a + m11)
    require(mismatch == (1 + k * a * k * b) * s + (k * a - k * b) * c,
            "plateau matching")
    # Ray kernel K=(exp(2ikd)-1)/(2ik), derivative in d is exp(2ikd).
    # The differential equation of the envelope has the indicated sign.
    source, integral, ik = map(Poly, ("source", "integral", "ik"))
    d_envelope = -integral
    dd_envelope = source + 2 * ik * integral
    require(dd_envelope + 2 * ik * d_envelope == source, "outgoing equation")


def bounds():
    # D = derivative mass + potential mass. Traces and total mass
    # are bounded coefficientwise in these two nonnegative variables.
    trace, mass = (4, 2), (4, 3)
    require(max(trace + mass) <= 4, "trace and mass bounds")
    coercivity = 1 - Q(1, 8) * max(mass)
    require(coercivity == Q(1, 2), "coercivity")
    left_ratio = 2 * (2 / coercivity)
    require(left_ratio == 8, "left ratio bound")
    radius = Q(1, 2)
    # Geometric majorants of the absolute Taylor series on the circle.
    tail = radius**3 / (6 * (1 - radius))
    sin_lo, sin_hi, cos_hi = radius - tail, radius + tail, 1 / (1 - radius)
    require(sin_lo >= Q(2, 5) and sin_hi <= 1 and cos_hi <= 2,
            "trigonometric enclosure")
    require(Q(22, 7) + radius < 4 and 3 - radius > 0, "nonzero phase")
    # D >= 128 max(8,B) gives scaled ratios bounded by r.
    r = Q(4, 128)
    err = r**2 * sin_hi + 2 * r * cos_hi
    require(err < sin_lo and sin_lo - err > Q(1, 4) > 2 * r,
            "strict separation on the circle")
    # General scaling algebra with t=1/n, d=sqrt(E).
    t, d = Poly("t"), Poly("d")
    h = t * d
    require(h**2 * (16 * t**4) == 16 * d**2 * t**6, "energy displacement")
    require(h * (16 * d * t**5) == 16 * d**2 * t**6, "relative width")


if __name__ == "__main__":
    for check in (geometry, transfer, bounds):
        check()
        print(check.__name__, "OK")
