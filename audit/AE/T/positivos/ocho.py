"""Certificado racional para ocho impares. Python 3.9 o posterior.
Tras normalizar, solo faltan 5+3 y 4+4. En el segundo caso se
han probado malas ambas cuaternas y cada clase se ordena.
Se conserva cada fila en su forma primitiva sobre los enteros.
Las ramas se descartan solo por contradicciones necesarias.
"""

from itertools import combinations as co
from math import gcd
import functools


def norm(v):
    g = gcd(*v)
    if not g:
        return v
    if next(i for i in v if i) < 0:
        g = -g
    return tuple(x // g for x in v)


def elim(v, e, p):
    if v[p] == 0:
        return v
    return norm(tuple(x * e[p] - y * v[p] for x, y in zip(v, e)))


def reduce(v, M):
    for e in M:
        v = elim(v, e, next(i for i, x in enumerate(e) if x))
    return v


def extend(M, v):
    j = next(i for i, x in enumerate(v) if x)
    return tuple(sorted([elim(e, v, j) for e in M] + [v]))


def run(k):
    n = 8
    r = [1] * k + [5] * (8 - k)

    def valid(v):
        return sum(i * j for i, j in zip(r, v)) % 8 == 0

    def rel(t, p):
        return tuple(int(i in t) * (1 if i in p else -1) for i in range(n))

    # Cada conjunto de cinco índices necesita al menos una relación.
    F = [
        {
            rel(t, p)
            for t in co(T, 4)
            for p in [(t[0], v) for v in t[1:]] + [t]
            if valid(rel(t, p))
        }
        for T in co(range(n), 5)
    ]
    avoid = [rel(t, t[:1]) for t in co(range(n), 2) if valid(rel(t, t[:1]))]
    solutions = []

    @functools.lru_cache(None)
    def solve(M):
        # No pueden coincidir dos números de la misma clase.
        if any(not any(reduce(v, M)) for v in avoid):
            return
        fs = []
        for f in F:
            a = set()
            for row in f:
                v = reduce(row, M)
                if not any(v):
                    break
                if valid(v):
                    a.add(v)
            else:
                if not a:
                    return
                fs.append(a)
        if not fs:
            solutions.append(M)
            return
        # Elegimos la cláusula pendiente con menos alternativas.
        for v in min(fs, key=len):
            m = extend(M, v)
            if all(valid(e) for e in m):
                solve(m)

    if k == 4:
        solve(tuple(sorted([rel((0, 1, 2, 3), (0, 3)), rel((4, 5, 6, 7), (4, 7))])))
    else:
        solve(())
    print(
        k, solve.cache_info(), len(solutions), {len(m) for m in solutions}, flush=True
    )
    for m in solutions[:1]:
        print(m, flush=True)
    if solutions:
        raise AssertionError("Quedaron ramas sin descartar")


if __name__ == "__main__":
    for k in [5, 4]:
        run(k)
