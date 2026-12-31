# Uniform proof machinery for mixed blocks: std blocks (size 3) 0..m-1, small blocks (size 2) m..m+t-1.
# Labels: [0,1,2] at std x std positions, SL=[0,2] elsewhere. p-groups (0,1),(2); q-groups (0,),(1,2).
import numpy as np, flint, itertools
PG=((0,1),(2,)); QG=((0,),(1,2)); SL=(0,2)
pgi={s:G for G,gr in enumerate(PG) for s in gr}; qgi={s:H for H,gr in enumerate(QG) for s in gr}
def k3(a,b,c): return np.einsum('i,j,k->ijk',a,b,c).ravel()
def det(M): return int(flint.fmpz_mat([[int(x) for x in r] for r in M]).det())
class Cfg:
    def __init__(s,m,t):
        s.m,s.t=m,t; s.bs=[3]*m+[2]*t; s.M=m+t; s.n=sum(s.bs); s.off=[sum(s.bs[:i]) for i in range(s.M)]
    def labels(s,i,j): return (0,1,2) if (i<s.m and j<s.m) else SL
def cell_columns(cfg,P,i0,j0):
    """labelled cell-local columns at parameters P (dict): la,mu [M]; f,fp: {(i0,s)}; g,gp: {(j0,s)}; p: {(G,k)} q: {(H,k)} in K^n"""
    M,bs,n=cfg.M,cfg.bs,cfg.n
    A=lambda k,s: P['f'][s]+P['la'][k]*P['fp'][s]          # a_{i0,k,s} (block i0 coords)
    B=lambda k,s: P['g'][s]+P['mu'][k]*P['gp'][s]          # b_{k,j0,s} (block j0 coords)
    C=lambda i,j,s: P['p'][pgi[s],j]+P['q'][qgi[s],i]
    Ia=np.eye(bs[i0],dtype=np.int64); Ib=np.eye(bs[j0],dtype=np.int64); E=np.eye(n,dtype=np.int64)
    cols=[]
    for s in cfg.labels(i0,j0):
        for e in range(n): cols.append((('3',s,e),k3(A(j0,s),B(i0,s),E[e])))
    for k in range(M):
        for s in cfg.labels(k,j0):
            for a in range(bs[i0]): cols.append((('1',k,s,a),k3(Ia[a],B(k,s),C(k,j0,s))))
        for s in cfg.labels(i0,k):
            for b in range(bs[j0]): cols.append((('2',k,s,b),k3(A(k,s),Ib[b],C(i0,k,s))))
    for G,gr in enumerate(PG):
        pres=[s for s in gr if any(s in cfg.labels(i,j0) for i in range(M))]
        if not pres: continue
        if 2*len(pres)>=bs[j0]: W=[('e',w,Ib[w]) for w in range(bs[j0])]
        else: (s,)=pres; W=[('g',s,P['g'][s]),('gp',s,P['gp'][s])]
        for a in range(bs[i0]):
            for w in W: cols.append((('xp',G,a)+w[:2],k3(Ia[a],w[2],P['p'][G,j0])))
    for H,gr in enumerate(QG):
        pres=[s for s in gr if any(s in cfg.labels(i0,j) for j in range(M))]
        if not pres: continue
        if 2*len(pres)>=bs[i0]: V=[('e',v,Ia[v]) for v in range(bs[i0])]
        else: (s,)=pres; V=[('f',s,P['f'][s]),('fp',s,P['fp'][s])]
        for b in range(bs[j0]):
            for v in V: cols.append((('xq',H,b)+v[:2],k3(v[2],Ib[b],P['q'][H,i0])))
    return cols
def rows_of(cfg,i0,j0,blocks):
    """row indices of A_i0 x B_j0 x C_blocks inside the cell (C coordinates in blocks)"""
    cs=[cfg.off[k]+x for k in blocks for x in range(cfg.bs[k])]
    return [ (a*cfg.bs[j0]+b)*cfg.n+c for a in range(cfg.bs[i0]) for b in range(cfg.bs[j0]) for c in cs]

def splus(cfg,i0,j0):
    S=[i0]+([j0] if j0!=i0 else [])
    S+=[k for k in range(cfg.m,cfg.M) if k not in S]
    rest=[k for k in range(cfg.m) if k not in S]
    if len(rest)%2: S.append(rest[-1]); rest=rest[:-1]
    units=[rest[i:i+2] for i in range(0,len(rest),2)]
    return S,units
def ctype(cfg,i0,j0):
    a='s' if i0<cfg.m else 'x'; b='s' if j0<cfg.m else 'x'
    return a+b+('d' if i0==j0 else 'o')
def role(S,units,k):
    if k in S: return ('S',S.index(k))
    for u,U in enumerate(units):
        if k in U: return ('U',U.index(k))
def specialize(cfg,i0,j0,TD,UD,SD):
    """TD: type data f,fp (b_i0 x?) g,gp; UD: unit data la,mu,p,q; SD: special data la,mu,p,q (per member r)"""
    S,units=splus(cfg,i0,j0); n=cfg.n
    P=dict(la=np.zeros(cfg.M,dtype=np.int64),mu=np.zeros(cfg.M,dtype=np.int64),
           f={s:np.array(TD['f'][s]) for s in range(3)},fp={s:np.array(TD['fp'][s]) for s in range(3)},
           g={s:np.array(TD['g'][s]) for s in range(3)},gp={s:np.array(TD['gp'][s]) for s in range(3)},p={},q={})
    def place(blocks,vec):
        v=np.zeros(n,dtype=np.int64); o=0
        for k in blocks: v[cfg.off[k]:cfg.off[k]+cfg.bs[k]]=vec[o:o+cfg.bs[k]]; o+=cfg.bs[k]
        return v
    for r,k in enumerate(S):
        P['la'][k]=SD['la'][r]; P['mu'][k]=SD['mu'][r]
        for G in range(2): P['p'][G,k]=place(S,SD['p'][r][G])
        for H in range(2): P['q'][H,k]=place(S,SD['q'][r][H])
    for U in units:
        for r,k in enumerate(U):
            P['la'][k]=UD['la'][r]; P['mu'][k]=UD['mu'][r]
            for G in range(2): P['p'][G,k]=place(U,UD['p'][r][G])
            for H in range(2): P['q'][H,k]=place(U,UD['q'][r][H])
    P['la'][j0]=0; P['mu'][i0]=0
    return P,S,units
def rel(lab,cfg,S,units):
    """relative label: replace block indices by roles, C coordinates by (role, x)"""
    if lab[0]=='3':
        e=lab[2]; k=max(i for i in range(cfg.M) if cfg.off[i]<=e); return ('3',lab[1],role(S,units,k),e-cfg.off[k])
    if lab[0] in ('1','2'): return (lab[0],role(S,units,lab[1]))+lab[2:]
    return lab
def blocks_mats(cfg,i0,j0,TD,UD,SD,SEL_S=None,SEL_U=None):
    P,S,units=specialize(cfg,i0,j0,TD,UD,SD)
    cols=cell_columns(cfg,P,i0,j0); rl=[rel(l,cfg,S,units) for l,_ in cols]
    vec={r:v for r,(l,v) in zip(rl,cols)}
    def is_unit(r,u):
        if r[0]=='3': return r[2]==('U',0) or r[2]==('U',1)
        if r[0] in ('1','2'): return r[1][0]=='U'
        return False
    # special: columns with roles in S
    spec_c=[r for r in rl if not ((r[0]=='3' and r[2][0]=='U') or (r[0] in ('1','2') and r[1][0]=='U'))]
    srows=rows_of(cfg,i0,j0,S)
    MS_all=np.array([vec[r] for r in spec_c]).T[srows] if spec_c else None
    unit_cols=[]
    for U in units:
        uc=[l for (l,_),r in zip(cols,rl) if (l[0]=='3' and any(cfg.off[k]<=l[2]<cfg.off[k]+cfg.bs[k] for k in U)) or (l[0] in ('1','2') and l[1] in U)]
        unit_cols.append(uc)
    return P,S,units,cols,rl,vec,spec_c,srows,unit_cols
