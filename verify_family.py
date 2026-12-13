"""Independent exact finite tests of the manuscript's conditional twist family.

Only Python's standard library is needed; no files are written.  These finite
tests supplement the written family theorem, not prove its general statement.
"""
from itertools import permutations, product
from math import gcd, factorial, prod


def require(condition, message):
    if not condition:
        raise ValueError(message)


def units(n):
    return {x for x in range(n) if gcd(x, n) == 1}


def powers(n, z):
    out, x = [1], z % n
    while x != 1:
        require(x not in out, 'The purported generator is not a unit')
        out.append(x)
        x = x * z % n
    return out


def is_daisy(n, generators):
    # Each new factor is slower than all preceding factors.
    vertices = [1]
    for z in generators:
        vertices = [b * a % n for b in powers(n, z) for a in vertices]
    target = units(n)
    require(len(vertices) == len(target) and set(vertices) == target,
            'The generators do not give a unique product representation')
    differences = [(vertices[i] - vertices[(i + 1) % len(vertices)]) % n
                   for i in range(len(vertices))]
    return len(set(differences)) == len(target) and set(differences) == target


def crt(residues, moduli):
    n = prod(moduli)
    return sum(a * (n // m) * pow(n // m, -1, m)
               for a, m in zip(residues, moduli)) % n


def test_family(prime_powers):
    primes, moduli = zip(*prime_powers)
    n, k = prod(moduli), len(moduli)
    primitive = [min(z for z in units(m) if len(powers(m, z)) == len(units(m)))
                 for m in moduli]
    d1 = len(units(moduli[0]))
    allowed = [[z for z in sorted(units(m)) if pow(z, d1, m) == 1]
               for m in moduli[1:]]
    tuples = orders = successes = 0
    for twists in product(*allowed):
        first = crt((primitive[0],) + twists, moduli)
        generators = [first]
        for i in range(1, k):
            residues = [1] * k
            residues[i] = primitive[i]
            generators.append(crt(residues, moduli))
        expected_good = all(z % p not in (1, pow(g, -1, p))
                            for z, p, g in zip(twists, primes[1:], primitive[1:]))
        count = 0
        for order in permutations(generators):
            observed = is_daisy(n, order)
            expected = expected_good and order[0] == first
            require(observed == expected, f'Twist criterion failed: {n}, {twists}, {order}')
            count += observed
            orders += 1
        require(count == (factorial(k - 1) if expected_good else 0),
                f'Wrong number of successful permutations for {n}')
        successes += count
        tuples += 1
    return tuples, orders, successes


def run():
    require(not any(is_daisy(15, order) for order in permutations((11, 7))),
            'The invalid twist should have no successful orders')
    require(is_daisy(15, (14, 7)) and not is_daisy(15, (7, 14)),
            'The successful twist should attain one order')
    cases = [((3, 3), (5, 5)), ((3, 9), (5, 5)),
             ((3, 3), (5, 25)), ((3, 3), (5, 5), (7, 7)),
             ((3, 9), (5, 5), (7, 7)), ((5, 5), (7, 7)),
             ((5, 25), (7, 7)), ((5, 5), (7, 7), (11, 11))]
    totals = [0, 0, 0]
    for case in cases:
        result = test_family(case)
        totals = [x + y for x, y in zip(totals, result)]
        print('twists', prod(m for _, m in case), result)
    first, slow = 15014, (6007, 6436, 1366, 6931)
    require(all(is_daisy(15015, (first,) + order) for order in permutations(slow)),
            'The stated 15015 family does not realize all 24 slow permutations')
    print('Modulo 15 negative and positive controls PASS; modulo 15015: 24 orders PASS')
    print('Finite family totals (tuples, orders, successes):', tuple(totals))
    print('General maximality remains a written theorem; these are finite exact tests.')


if __name__ == '__main__':
    run()
