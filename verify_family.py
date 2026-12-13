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


def counter(n, generators):
    # Each new factor is slower than all preceding factors.
    vertices = [1]
    for z in generators:
        vertices = [b * a % n for b in powers(n, z) for a in vertices]
    target = units(n)
    require(len(vertices) == len(target) and set(vertices) == target,
            'The generators do not give a unique product representation')
    return tuple(vertices)


def is_daisy(n, generators):
    vertices = counter(n, generators)
    target = units(n)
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


def test_all_roots(prime_powers):
    """Check every primitive root and twist, including uniqueness of lists."""
    require(bool(prime_powers), 'At least one cyclic factor is required')
    primes, moduli = zip(*prime_powers)
    n, k = prod(moduli), len(moduli)
    degrees = [len(units(m)) for m in moduli]
    roots = [[g for g in sorted(units(m)) if len(powers(m, g)) == d]
             for m, d in zip(moduli, degrees)]
    allowed = [[z for z in sorted(units(m)) if pow(z, degrees[0], m) == 1]
               for m in moduli[1:]]
    predicted = factorial(k - 1) * prod(len(units(d)) for d in degrees)
    for p, m in zip(primes[1:], moduli[1:]):
        predicted *= gcd(degrees[0], m // p) * (
            gcd(degrees[0], p - 1) - 1 - int(degrees[0] % (p - 1) == 0))
    seen = set()
    tuples = orders = successes = 0
    for primitive in product(*roots):
        for twists in product(*allowed):
            first = crt((primitive[0],) + twists, moduli)
            generators = [first]
            for i in range(1, k):
                residues = [1] * k
                residues[i] = primitive[i]
                generators.append(crt(residues, moduli))
            expected_good = all(z % p not in (1, pow(g, -1, p))
                                for z, p, g in zip(twists, primes[1:], primitive[1:]))
            for order in permutations(generators):
                observed = is_daisy(n, order)
                require(observed == (expected_good and order[0] == first),
                        f'All-root twist criterion failed for {n}')
                orders += 1
                if observed:
                    vertices = counter(n, order)
                    require(vertices not in seen, f'Duplicate directed list for {n}')
                    seen.add(vertices)
                    successes += 1
            tuples += 1
    require(successes == len(seen) == predicted,
            f'Closed list count failed for {n}: {successes}, expected {predicted}')
    return tuples, orders, successes


def test_rebuilt_projections():
    first, slow = 15014, (6007, 6436, 1366, 6931)
    moduli = (5, 7, 11, 13)
    checked = 0
    for mask in range(1, 1 << len(slow)):
        retained = [i for i in range(len(slow)) if not (mask >> i) & 1]
        modulus = 3 * prod(moduli[i] for i in retained)
        for order in permutations(retained):
            generators = (first % modulus,) + tuple(slow[i] % modulus for i in order)
            require(is_daisy(modulus, generators), 'Rebuilt projection failed')
            checked += 1
    projected = tuple(x % 3 for x in counter(15, (14, 7)))
    require(len(projected) == 8 and all(projected.count(x) == 4 for x in units(3)),
            'Termwise projection must retain repetitions')
    require(counter(3, (14 % 3,)) == (1, 2), 'Rebuilt counter has the wrong length')
    return checked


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
    require(tuple(totals) == (30, 140, 17), 'Original family totals changed')
    all_totals = [0, 0, 0]
    for case in [((3, 3),), ((3, 9),), ((5, 25),)] + cases:
        result = test_all_roots(case)
        print('all primitive roots', prod(m for _, m in case), result)
        all_totals = [x + y for x, y in zip(all_totals, result)]
    print('All-root totals (tuples, orders, distinct successful lists):', tuple(all_totals))
    require(tuple(all_totals) == (255, 1203, 149), 'All-root aggregate totals changed')
    # Here gcd(d1, 25/5)=5: one admissible residue has five distinct lifts.
    multiple_lifts = test_all_roots(((11, 11), (5, 25)))
    require(multiple_lifts == (320, 640, 160), 'Multiple-lift totals changed')
    require(len([z for z in units(25) if pow(z, 10, 25) == 1 and z % 5 == 4]) == 5,
            'The new case must exercise five lifts of an admissible residue')
    print('Multiple-lift all-root case modulo 275:', multiple_lifts)
    projection_count = test_rebuilt_projections()
    require(projection_count == 41, 'Rebuilt projection total changed')
    print('Rebuilt coordinate projections checked:', projection_count)
    print('General maximality remains a written theorem; these are finite exact tests.')


if __name__ == '__main__':
    run()
