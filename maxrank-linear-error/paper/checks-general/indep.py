"""Independent check of the general-n construction (RESULTS.md section 6), written from the text only:
blocks of size 3 and 2, labels {0,1,2} on 3x3 positions and {0,2} on positions with a size-2 block,
sharing p1=p0, q2=q1, no diagonal terms; cancellation of each group G in a column/row by a basis of the
block (cost b) if 2|G| >= b, else by the bilinear pair (cost 2|G|).
Checks: exact zero sum over Z, length = formula, Jacobian rank n^3 mod a large prime at a random integer point."""
import numpy as np, sys, flint
P=2**61-1
def build(n,rng):
    if n%3==0: sizes=[3]*(n//3)
    elif n%3==2: sizes=[3]*(n//3)+[2]
    else: sizes=[3]*((n-4)//3)+[2,2]
    off=np.cumsum([0]+sizes); m=len(sizes)
    R=lambda *s: rng.integers(-50,51,s).astype(object)
    lam=R(m); mu=R(m)
    f={(i,s):R(sizes[i]) for i in range(m) for s in range(3)}; fp={(i,s):R(sizes[i]) for i in range(m) for s in range(3)}
    g={(j,s):R(sizes[j]) for j in range(m) for s in range(3)}; gp={(j,s):R(sizes[j]) for j in range(m) for s in range(3)}
    p0=[R(n) for _ in range(m)]; p2=[R(n) for _ in range(m)]; q0=[R(n) for _ in range(m)]; q1=[R(n) for _ in range(m)]
    pv=lambda s,j: p0[j] if s<2 else p2[j]; qv=lambda s,i: q0[i] if s==0 else q1[i]
    def emb(i,x): v=np.zeros(n,dtype=object); v[off[i]:off[i+1]]=x; return v
    labels=lambda i,j: (0,1,2) if sizes[i]==3 and sizes[j]==3 else (0,2)
    A=lambda i,j,s: emb(i,f[i,s]+lam[j]*fp[i,s]); B=lambda i,j,s: emb(j,g[j,s]+mu[i]*gp[j,s])
    T=[]
    for i in range(m):
        for j in range(m):
            for s in labels(i,j): T.append((A(i,j,s),B(i,j,s),pv(s,j)+qv(s,i)))
    nord=len(T)
    for j in range(m):   # p side
        for G,c in (((0,1),p0[j]),((2,),p2[j])):
            pres=[(i,s) for i in range(m) for s in labels(i,j) if s in G]
            Gs=sorted({s for _,s in pres})
            if 2*len(Gs)>=sizes[j]:
                for e in range(sizes[j]):
                    x=sum(B(i,j,s)[off[j]+e]*A(i,j,s) for i,s in pres)
                    T.append((-x,emb(j,np.eye(sizes[j],dtype=int)[e].astype(object)),c))
            else:
                for s in Gs:
                    X=sum(A(i,j,s) for i,ss in pres if ss==s); Y=sum(mu[i]*A(i,j,s) for i,ss in pres if ss==s)
                    T.append((-X,emb(j,g[j,s]),c)); T.append((-Y,emb(j,gp[j,s]),c))
    for i in range(m):   # q side
        for G,c in (((0,),q0[i]),((1,2),q1[i])):
            pres=[(j,s) for j in range(m) for s in labels(i,j) if s in G]
            Gs=sorted({s for _,s in pres})
            if 2*len(Gs)>=sizes[i]:
                for e in range(sizes[i]):
                    y=sum(A(i,j,s)[off[i]+e]*B(i,j,s) for j,s in pres)
                    T.append((emb(i,-np.eye(sizes[i],dtype=int)[e].astype(object)),y,c))
            else:
                for s in Gs:
                    U=sum(B(i,j,s) for j,ss in pres if ss==s); W=sum(lam[j]*B(i,j,s) for j,ss in pres if ss==s)
                    T.append((-emb(i,f[i,s]),U,c)); T.append((-emb(i,fp[i,s]),W,c))
    return T,nord,sizes
def check(n,seed=1):
    rng=np.random.default_rng(seed); T,nord,sizes=build(n,rng)
    S=sum(np.einsum('i,j,k->ijk',a,b,c) for a,b,c in T)
    zero=not np.any(S)
    r=len(T); N=n**3
    J=flint.nmod_mat(N,3*n*r,P)
    for t,(a,b,c) in enumerate(T):
        a=[int(x)%P for x in a]; b=[int(x)%P for x in b]; c=[int(x)%P for x in c]
        for x in range(n):
            for y in range(n):
                for z in range(n):
                    row=(x*n+y)*n+z
                    J[row,3*n*t+x]=b[y]*c[z]%P; J[row,3*n*t+n+y]=a[x]*c[z]%P; J[row,3*n*t+2*n+z]=a[x]*b[y]%P
    rk=J.rank()
    form={0:(n*n+10*n)//3,2:(n*n+10*n+6)//3,1:(n*n+10*n+16)//3}[n%3]
    print(f"n={n} sizes={sizes} length={r} formula={form} zero_sum={zero} jac_rank={rk}/{N} -> {'OK' if zero and rk==N and r==form else 'FAIL'}",flush=True)
for n in map(int,sys.argv[1:]): check(n)
