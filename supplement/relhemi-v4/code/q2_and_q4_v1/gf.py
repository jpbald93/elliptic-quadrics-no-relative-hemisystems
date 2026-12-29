"""Small finite fields GF(q), q = p^e, elements 0..q-1 (base-p digit vectors of polynomial coefficients)."""
import numpy as np

def _factor(q):
    for p in range(2, q + 1):
        if q % p == 0:
            e, r = 0, q
            while r % p == 0:
                r //= p; e += 1
            assert r == 1, "q must be a prime power"
            return p, e

# irreducible polynomials (monic, low degree coefficients first, excluding leading 1)
_IRR = {(2, 2): [1, 1], (2, 3): [1, 1, 0], (2, 4): [1, 1, 0, 0], (3, 2): [1, 0], (5, 2): [2, 0], (7, 2): [3, 0],
        (2, 6): [1, 1, 0, 0, 0, 0], (3, 3): [1, 2, 0]}

class GF:
    def __init__(self, q):
        self.q = q
        p, e = _factor(q)
        self.p, self.e = p, e
        if e == 1:
            a = np.arange(q)
            self.add = (a[:, None] + a[None, :]) % p
            self.mul = (a[:, None] * a[None, :]) % p
        else:
            irr = _IRR[(p, e)]  # x^e = -sum irr[i] x^i
            def digits(x):
                return [(x // p ** i) % p for i in range(e)]
            def fromdigits(d):
                return sum(int(d[i]) * p ** i for i in range(e))
            add = np.zeros((q, q), dtype=np.int64); mul = np.zeros((q, q), dtype=np.int64)
            for x in range(q):
                dx = digits(x)
                for y in range(q):
                    dy = digits(y)
                    add[x, y] = fromdigits([(dx[i] + dy[i]) % p for i in range(e)])
                    prod = [0] * (2 * e - 1)
                    for i in range(e):
                        for j in range(e):
                            prod[i + j] += dx[i] * dy[j]
                    for k in range(2 * e - 2, e - 1, -1):
                        c = prod[k] % p
                        if c:
                            prod[k] = 0
                            for i in range(e):
                                prod[k - e + i] -= c * irr[i]
                    mul[x, y] = fromdigits([c % p for c in prod[:e]])
            self.add, self.mul = add, mul
        self.neg = np.array([int(np.where(self.add[x] == 0)[0][0]) for x in range(q)])
        self.sub = self.add[:, self.neg]
        inv = np.zeros(q, dtype=np.int64)
        for x in range(1, q):
            inv[x] = int(np.where(self.mul[x] == 1)[0][0])
        self.inv = inv
        # check field axioms quickly
        assert (self.mul[1] == np.arange(q)).all()
        # a primitive element
        for g in range(2 if q > 2 else 1, q):
            seen, x = set(), 1
            for _ in range(q - 1):
                x = self.mul[x, g]; seen.add(int(x))
            if len(seen) == q - 1:
                self.prim = g; break
        # frobenius x -> x^p
        self.frob = np.array([self.pow(x, p) for x in range(q)])

    def pow(self, x, k):
        r = 1
        for _ in range(k):
            r = self.mul[r, x]
        return int(r)

    def tr(self, x):
        """absolute trace to GF(p) (as element of GF(q))"""
        s, y = 0, x
        for _ in range(self.e):
            s = self.add[s, y]; y = self.frob[y]
        return int(s)
