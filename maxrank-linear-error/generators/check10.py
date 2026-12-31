"""Independent check of the 3m^2+10m construction, written from the paper's definitions.
(1) residual identity (exact, random integer parameters);
(2) at the specialization of every cell, the selected 27m x 27m minor is block upper triangular
    with diagonal blocks M_S and copies of M_2, and det = +-det(M_S) det(M_2)^#pairs;
(3) the seed determinants."""
import numpy as np, json, sys, itertools, flint
SD=json.load(open(sys.argv[1]))           # seed data
def det(M): return int(flint.fmpz_mat([[int(x) for x in r] for r in M]).det())
def emb(m,i,x):
    v=np.zeros(3*m,dtype=object); v[3*i:3*i+3]=x; return v
E3=[np.array(r,dtype=object) for r in np.eye(3,dtype=int)]
def k3(a,b,c): return np.einsum('i,j,k->ijk',a,b,c).astype(object)
class Conf:
    def __init__(s,m,la,mu,f,fp,g,gp,p0,p2,q0,q1):
        s.m=m; s.la,s.mu,s.f,s.fp,s.g,s.gp=la,mu,f,fp,g,gp
        s.p={0:p0,1:p0,2:p2}; s.q={0:q0,1:q1,2:q1}
    def a(s,i,j,t): return emb(s.m,i,s.f[i][t]+s.la[j]*s.fp[i][t])
    def b(s,i,j,t): return emb(s.m,j,s.g[j][t]+s.mu[i]*s.gp[j][t])
    def c(s,i,j,t): return s.p[t][j]+s.q[t][i]
    def ordinary(s):
        m=s.m; return [((i,j,t),s.a(i,j,t),s.b(i,j,t),s.c(i,j,t)) for i in range(m) for j in range(m) for t in range(3)]
    def cancel(s):
        m=s.m; R=[]
        for j in range(m):
            for e in range(3):
                x=sum(s.b(i,j,t)[3*j+e]*s.a(i,j,t) for i in range(m) for t in (0,1))
                R.append((('xp0',j,e),-x,emb(m,j,E3[e]),s.p[0][j]))
            X=sum(s.a(i,j,2) for i in range(m)); Y=sum(s.mu[i]*s.a(i,j,2) for i in range(m))
            R.append((('xp2g',j),-X,emb(m,j,s.g[j][2]),s.p[2][j])); R.append((('xp2gp',j),-Y,emb(m,j,s.gp[j][2]),s.p[2][j]))
        for i in range(m):
            for e in range(3):
                y=sum(s.a(i,j,t)[3*i+e]*s.b(i,j,t) for j in range(m) for t in (1,2))
                R.append((('xq1',i,e),-emb(m,i,E3[e]),y,s.q[1][i]))
            U=sum(s.b(i,j,0) for j in range(m)); W=sum(s.la[j]*s.b(i,j,0) for j in range(m))
            R.append((('xq0f',i),-emb(m,i,s.f[i][0]),U,s.q[0][i])); R.append((('xq0fp',i),-emb(m,i,s.fp[i][0]),W,s.q[0][i]))
        return R
def rnd(m,rng):
    R=lambda *sh: rng.integers(-9,10,sh).astype(object)
    return Conf(m,list(R(m)),list(R(m)),R(m,3,3),R(m,3,3),R(m,3,3),R(m,3,3),R(m,3*m),R(m,3*m),R(m,3*m),R(m,3*m))
# ---- (1) residual identity
rng=np.random.default_rng(7)
for m in range(1,5):
    C=rnd(m,rng); T=sum(k3(a,b,c) for _,a,b,c in C.ordinary())+sum(k3(a,b,c) for _,a,b,c in C.cancel())
    assert not np.any(T) and len(C.cancel())==10*m
print('(1) zero sum, length 3m^2+10m: ok for m=1..4')
# ---- specialization
def spec(m,i0,j0):
    out=[k for k in range(m) if k not in (i0,j0)]
    diag=(i0==j0)
    if len(out)%2: key='diag+' if diag else 'off+'; Sp=([i0] if diag else [i0,j0])+[out[0]]; out=out[1:]
    else: key='diag' if diag else 'off'; Sp=[i0] if diag else [i0,j0]
    pairs=[out[t:t+2] for t in range(0,len(out),2)]
    z3=np.zeros(3,dtype=object)
    la=[1]*m; mu=[1]*m; la[j0]=0; mu[i0]=0
    f=[[z3]*3 for _ in range(m)]; fp=[[z3]*3 for _ in range(m)]; g=[[z3]*3 for _ in range(m)]; gp=[[z3]*3 for _ in range(m)]
    f[i0]=E3; fp[i0]=[np.array(r,dtype=object) for r in SD['Fp']]; g[j0]=E3; gp[j0]=[np.array(r,dtype=object) for r in SD['Gp']]
    p0=[np.zeros(3*m,dtype=object) for _ in range(m)]; p2=[x.copy() for x in p0]; q0=[x.copy() for x in p0]; q1=[x.copy() for x in p0]
    def put(blocks,k,data):
        for name,arr in (('p0',p0),('p2',p2),('q0',q0),('q1',q1)):
            v=data[name]
            for h,kk in enumerate(blocks): arr[k][3*kk:3*kk+3]=v[3*h:3*h+3]
    S=SD['special'][key]
    for h,k in enumerate(Sp): put(Sp,k,S['vec'][h])
    if 'lam_extra' in S: la[Sp[-1]],mu[Sp[-1]]=S['lam_extra']
    for U in pairs:
        for r,k in enumerate(U):
            la[k],mu[k]=SD['pair']['lam'][r],SD['pair']['mu'][r]; put(U,k,SD['pair']['vec'][r])
    return Conf(m,la,mu,f,fp,g,gp,p0,p2,q0,q1),Sp,pairs,key
def columns(C,i0,j0,Sp,pairs):
    """the selected columns, in order: special group, then pair groups; each as a tensor in A_i0 x B_j0 x C"""
    m=C.m; cols=[]
    def ord_first(i,j,t,e): return k3(E3[e],C.b(i,j,t)[3*j0:3*j0+3],C.c(i,j,t))
    def ord_second(i,j,t,e): return k3(C.a(i,j,t)[3*i0:3*i0+3],E3[e],C.c(i,j,t))
    def ord_third(t,v): return k3(C.a(i0,j0,t)[3*i0:3*i0+3],C.b(i0,j0,t)[3*j0:3*j0+3],v)
    unitv=lambda c: emb(m,0,z) if False else np.eye(3*m,dtype=int)[c].astype(object)
    key=None
    # special group
    sp=[]
    for t in range(3):
        for k in Sp:
            for e in range(3): sp.append(ord_third(t,unitv(3*k+e)))
    for k in Sp:
        for t in range(3):
            for e in range(3):
                if not (k==i0 and e==t): sp.append(ord_first(k,j0,t,e))
    for k in Sp:
        for t in range(3):
            for e in range(3):
                if not (k==j0 and e==t): sp.append(ord_second(i0,k,t,e))
    return sp
def canc_cols(C,i0,j0,which):
    m=C.m; out=[]
    for w in which:
        if w[0]=='xp0': out.append(k3(E3[w[1]],E3[w[2]],C.p[0][j0]))
        elif w[0]=='xp2g': out.append(k3(E3[w[1]],C.g[j0][2],C.p[2][j0]))
        else: out.append(k3(E3[w[1]],C.gp[j0][2],C.p[2][j0]))
    return out
def pair_cols(C,i0,j0,U):
    m=C.m; I=np.eye(3*m,dtype=int)
    cols=[k3(C.a(i0,j0,t)[3*i0:3*i0+3],C.b(i0,j0,t)[3*j0:3*j0+3],I[3*k+e].astype(object)) for t in range(3) for k in U for e in range(3)]
    cols+=[k3(E3[e],C.b(k,j0,t)[3*j0:3*j0+3],C.c(k,j0,t)) for k in U for t in range(3) for e in range(3)]
    cols+=[k3(C.a(i0,k,t)[3*i0:3*i0+3],E3[e],C.c(i0,k,t)) for k in U for t in range(3) for e in range(3)]
    return cols
def minor(m,i0,j0):
    C,Sp,pairs,key=spec(m,i0,j0)
    groups=[(Sp,columns(C,i0,j0,Sp,pairs)+canc_cols(C,i0,j0,[tuple(w) for w in SD['special'][key]['cancel']]))]
    groups+=[(U,pair_cols(C,i0,j0,U)) for U in pairs]
    blocks=[g[0] for g in groups]
    rows=[]; 
    for B in blocks:
        rows+=[(a*3+b)*3*m+3*k+c for a in range(3) for b in range(3) for k in B for c in range(3)]
    assert sorted(rows)==list(range(27*m))
    M=np.array([v.ravel()[rows] for _,cs in groups for v in cs]).T
    # block structure check
    r0=0; c0=0; diag=[]
    for B,cs in groups:
        h=27*len(B); w=len(cs); assert h==w,(h,w)
        assert not np.any(M[r0+h:,c0:c0+w]), 'not block upper triangular'
        diag.append(det(M[r0:r0+h,c0:c0+w])); r0+=h; c0+=w
    return det(M),diag,key
if __name__=='__main__':
    seeds={}
    for name,(m,i0,j0) in {'M_D':(1,0,0),'M_B':(2,0,1),'M_D+':(2,0,0),'M_B+':(3,0,1)}.items():
        d,_,_=minor(m,i0,j0); seeds[name]=d
    d,diag,_=minor(4,0,0); seeds['M_2']=diag[1]
    print('(3) seed determinants:',seeds)
    for m in range(1,int(sys.argv[2])+1):
        ok=True
        for i0 in range(m):
            for j0 in range(m):
                d,diag,key=minor(m,i0,j0)
                pred={'diag':seeds['M_D'],'off':seeds['M_B'],'diag+':seeds['M_D+'],'off+':seeds['M_B+']}[key]
                ok&= diag[0]==pred and all(x==seeds['M_2'] for x in diag[1:]) and d==np.prod([int(x) for x in diag],dtype=object) and d!=0
        print(f'(2) m={m}: all {m*m} cells block upper triangular, det = det(M_S) det(M_2)^#pairs != 0: {ok}',flush=True)
