"""Independent modular order checks. Python 3 standard library."""
from math import gcd
from itertools import permutations

def literature():
    # Preece and Vaughan, Section 6, slowest digit first in the printed paper.
    cases=[(225,46,118,76),(261,190,46,88),(275,126,56,232),
           (279,37,190,94),(315,31,127,211),(319,78,262,12),(341,243,287,218)]
    def good(n,gen):
        U={v for v in range(1,n) if gcd(n,v)==1}
        out=[]
        for G in permutations(gen):
            L=[1]
            for z in G:
                w=[1]
                x=z%n
                assert x in U
                while x!=1:
                    w.append(x)
                    x=x*z%n
                L=[x*y%n for x in w for y in L]
            assert len(L)==len(U) and set(L)==U
            if {(x-y)%n for x,y in zip(L,L[1:]+L[:1])}==U:out.append(G)
        return sorted(out)
    for n,a,b,c in cases:
        assert good(n,[-1,a,b,c])==sorted((-1,)+z for z in permutations([a,b,c])),n
    assert good(91,[8,79,27,16])==[(16,8,27,79),(16,27,8,79),(16,27,79,8)]
    assert all(t in good(571,[64,167,461,-1]) for t in [(-1,461,167,64),(-1,167,461,64)])
    assert len(good(73,[16,63]))==2
    print('Preece and Vaughan: seven six-order examples and the 91, 571 and 73 tests PASS')

def orders():
    total=unordered=success=merges=splits=attempts=three=0
    for n in range(3,91):
        U={x for x in range(1,n) if gcd(n,x)==1}
        def cyc(z):
            x,p=z,[1]
            while x!=1:
                p.append(x)
                x=x*z%n
            return p
        C={z:cyc(z) for z in U if z!=1}
        def extend(P,z):return [x*y%n for y in C[z] for x in P]
        def all_sets(G,P):
            if len(P)==len(U):
                yield G
                return
            for z in C:
                if G and z<=G[-1]:continue
                if len(U)%(len(P)*len(C[z])):continue
                A=extend(P,z)
                if len(set(A))==len(A):yield from all_sets(G+(z,),A)
        def check(G):
            L=[1]
            for z in G:L=extend(L,z)
            assert len(L)==len(U) and set(L)==U
            actual={(x-y)%n for x,y in zip(L,L[1:]+L[:1])}==U
            prod=1
            for z in G:prod=prod*z%n
            B=(1-prod)%n
            good=B in U
            tail={1}
            for z in reversed(G):
                good=good and ((1-prod)*pow(B,-1,n))%n in tail
                prod=prod*pow(z,-1,n)%n
                tail=set(extend(tail,z))
            assert actual==good,(n,G)
            return actual
        for g in all_sets((),[1]):
            unordered+=1
            for G in permutations(g):
                total+=1
                if not check(G):continue
                success+=1
                F=1
                B=1
                for z in G:B=B*z%n
                B=(1-B)%n
                for j,z in enumerate(G):
                    d=len(C[z])
                    if j+1<len(G):
                        attempts+=1
                        w=z*G[j+1]%n
                        assert len(cyc(w))==d*len(C[G[j+1]])//gcd(d,len(C[G[j+1]]))
                    if j+1<len(G) and gcd(d,len(C[G[j+1]]))==1:
                        assert check(G[:j]+(z*G[j+1]%n,)+G[j+2:])
                        merges+=1
                    for a in range(2,d):
                        if d%a or gcd(a,d//a)!=1:continue
                        b=d//a
                        u=pow(z,b*pow(b,-1,a),n)
                        v=z*pow(u,-1,n)%n
                        tail={1}
                        for t in (v,)+G[j+1:]:tail=set(extend(tail,t))
                        assert check(G[:j]+(u,v)+G[j+1:])==(((1-F*u)*pow(B,-1,n))%n in tail)
                        if b==3 and j==len(G)-1:
                            assert check(G[:j]+(u,v))==(((v-1)*(F+pow(v*z,-1,n)))%n==0)
                            three+=1
                        splits+=1
                    F=F*z%n
    actual=(unordered,total,success,merges,attempts,splits,three)
    expected=(6115,31639,1049,342,736,2084,256)
    if actual != expected:
        raise ValueError(f'Published aggregate totals differ: {actual} != {expected}')
    print('n=3..90:',unordered,'unordered generator tuples,',total,'orders,',success,'successful,',merges,'merges out of',attempts,'adjacencies,',splits,'splits,',three,'order-three checks; all totals asserted')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    literature()
    orders()
