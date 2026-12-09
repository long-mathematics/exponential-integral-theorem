"""Verify Hasse derivative divisibility by multiplying integer polynomials."""
from math import comb


if __name__=='__main__':
    cases=0
    for p in (2,3,5,7):
        for a in range(-2,4):
            for lift in (-2,-1,0,1,2):
                b=a**p+p*lift
                factor=[comb(p,k)*a**(p-k) for k in range(p+1)]
                factor[0]-=b
                power=[1]
                for h in range(7):
                    for j,c in enumerate(power):
                        assert c % (p**max(0,h-j//p))==0
                        cases+=1
                    nxt=[0]*(len(power)+p)
                    for i,c in enumerate(power):
                        for j,d in enumerate(factor):
                            nxt[i+j]+=c*d
                    power=nxt
    print(f'{cases} integer Hasse coefficients satisfy the stated divisibility bound.')
