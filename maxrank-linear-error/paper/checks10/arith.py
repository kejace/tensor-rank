import math
def g(s): return 5 if s==3 else -(-s**3//(3*s-2))
def B(n): return min(g(s)*(-(-n//s))*(-(-n//s)+1) for s in range(1,n+1))
def ours(n): m=-(-n//3); return 3*m*m+10*m
def low(n): return -(-n**3//(3*n-2))
N=3000
bad_cl=[n for n in range(1,N) if ours(n)>=n*(n+1)//2 and True]
print('last n with ours >= n(n+1)/2:',max(n for n in range(1,N) if ours(n)>=n*(n+1)/2))
print('last n with ours >= B:',max(n for n in range(1,1500) if ours(n)>=B(n)))
for n in [30,48,99,150,300,1000]: print(n,low(n),n+low(n),ours(n),B(n),n*(n+1)//2)
print(all(3*ours(n)<=n*n+14*n+24 for n in range(1,5000)))
