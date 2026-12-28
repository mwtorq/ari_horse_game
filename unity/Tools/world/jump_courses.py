"""The jump ring's courses (B1578): makes them, checks them as rideable tracks, and draws them.

python3 -I Tools/world/jump_courses.py            checks the table in Assets/Ranch/Scripts/JumpCourse.cs
python3 -I Tools/world/jump_courses.py --table    prints the table's rows from the three designs below
python3 -I Tools/world/jump_courses.py --draw OUT.png    draws the table's courses with the line you ride

A design is three straight lines of two fences: long side, long side, diagonal; long side, diagonal, long side; or
diagonal, long side, diagonal. Each is also ridden mirrored left to right and end to end.
"""
import math
import os
import re
import sys

HX, HZ = 20, 35                     # half the ring inside its rails, m
CODE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../Assets/Ranch/Scripts/JumpCourse.cs")

def mod(a): return a%(2*math.pi)
def dubins(p,q,R):
    """shortest left/right arc-straight-arc path; poses (x,z,heading cw from north). returns points"""
    best=None
    for s1 in (1,-1):
        for s2 in (1,-1):
            # circle centers: turning right (s=1) center at right side
            f=lambda P,s:(P[0]+s*R*math.cos(P[2]),P[1]-s*R*math.sin(P[2]))
            a,b=f(p,s1),f(q,s2); dx,dz=b[0]-a[0],b[1]-a[1]; D=math.hypot(dx,dz)
            if D<1e-6: continue
            h=math.atan2(dx,dz)
            if s1==s2: th=h; L=D
            else:
                if D<2*R: continue
                L=math.sqrt(D*D-4*R*R); th=h+s1*math.atan2(2*R,L)
            t1=mod(s1*(th-p[2])); t2=mod(s2*(q[2]-th))
            if t1>2*math.pi-1e-6:t1=0
            if t2>2*math.pi-1e-6:t2=0
            tot=R*(t1+t2)+L
            if best is None or tot<best[0]: best=(tot,s1,t1,L,th,s2,t2)
    _,s1,t1,L,th,s2,t2=best
    pts=[];x,z,h=p
    def go(k,length):
        nonlocal x,z,h
        n=max(1,int(length/.25)); 
        for _ in range(n):
            d=length/n; h2=h+k*d; m=(h+h2)/2; x+=math.sin(m)*d; z+=math.cos(m)*d; h=h2; pts.append((x,z))
    if t1: go(s1/R,R*t1)
    go(0,L)
    if t2: go(s2/R,R*t2)
    return pts,(t1+t2)
def line(a,b):
    n=max(1,int(math.dist(a,b)/.25)); return [(a[0]+(b[0]-a[0])*i/n,a[1]+(b[1]-a[1])*i/n) for i in range(n+1)]
def track(c,radii=(13,12,11,10,9,8,7.5)):
    P=[(c[3*i],c[3*i+1],math.radians(c[3*i+2])) for i in range(8)]
    seq=[P[0]]+P[2:]+[P[1]]
    adv=lambda p,d:(p[0]+math.sin(p[2])*d,p[1]+math.cos(p[2])*d,p[2])
    pts=[seq[0][:2]];rep=[]
    for i in range(len(seq)-1):
        a,b=seq[i],seq[i+1]
        d=math.dist(a[:2],b[:2]); al=math.atan2(b[0]-a[0],b[1]-a[1])
        straight=abs(math.remainder(al-a[2],2*math.pi))<.02 and abs(math.remainder(b[2]-a[2],2*math.pi))<.02
        if straight: pts+=line(a[:2],b[:2]); rep.append(('line',round(d,1))); continue
        A,B=adv(a,4),adv(b,-6); opts=[]
        for R in radii:
            q,t=dubins(A,B,R)
            if t>math.radians(300): continue
            m=min(min(HX-abs(x),HZ-abs(z)) for x,z in q)
            if m>=2: opts.append((R,q,m,t)); break
        if not opts: rep.append(('NO TURN',i)); pts+=line(a[:2],b[:2]); continue
        R,q,m,t=opts[0]; pts+=line(a[:2],A[:2])+q+line(B[:2],b[:2]); rep.append(('turn R%g'%R,round(math.degrees(t)),'rail %.1f'%m))
    # clearance
    bad=[]
    items=[]
    for i,p in enumerate(P):
        cx,cz=math.cos(p[2]),-math.sin(p[2]); w=2.0 if i<2 else 1.9
        for k in range(-4,5): items.append((i,p[0]+cx*w*k/4,p[1]+cz*w*k/4))
        if i>=2: items.append((i,p[0]+3*cx-.7*math.sin(p[2]),p[1]+3*cz-.7*math.cos(p[2])))
    for n in range(8):
        mm=1e9
        for x,z in pts:
            # own crossing excluded: skip points close to where the line crosses this thing in its direction
            p=P[n]; al=(x-p[0])*math.sin(p[2])+(z-p[1])*math.cos(p[2]); la=(x-p[0])*math.cos(p[2])-(z-p[1])*math.sin(p[2])
            if abs(la)<.4 : continue
            for i,a,b in items:
                if i==n: mm=min(mm,math.hypot(x-a,z-b))
        if mm<1.6: bad.append((n,round(mm,1)))
    L=sum(math.dist(pts[i],pts[i+1]) for i in range(len(pts)-1))
    return pts,rep,bad,L
def draw(cs,path,title,cols=6,S=7):
    from PIL import Image, ImageDraw, ImageFont
    F=lambda s:ImageFont.truetype(os.path.join(os.path.dirname(CODE), "../../Fonts/Resources/GameFont/Signika-Bold.ttf"),s)
    W,H=int(2*HX*S+36),int(2*HZ*S+60); rows=(len(cs)+cols-1)//cols
    im=Image.new('RGB',(W*cols,H*rows+50),'white'); d=ImageDraw.Draw(im); d.text((12,10),title,fill='black',font=F(24))
    for n,c in enumerate(cs):
        ox,oy=(n%cols)*W+W/2,50+(n//cols)*H+H/2; Q=lambda x,z:(ox+x*S,oy-z*S)
        d.rectangle([Q(-HX,HZ),Q(HX,-HZ)],fill=(232,214,178),outline=(120,90,60),width=3)
        d.line([Q(-HX,5),Q(-HX,-3)],fill='white',width=5)
        pts,_,_,_=track(c); d.line([Q(*p) for p in pts],fill=(120,150,210),width=2)
        def bar(x,z,h,w,col,t,o):
            a=math.radians(h); cx,cz=math.cos(a),-math.sin(a)
            d.line([Q(x-cx*w,z-cz*w),Q(x+cx*w,z+cz*w)],fill=col,width=7); tx,ty=Q(x+cx*o-math.sin(a)*.7,z+cz*o-math.cos(a)*.7); d.text((tx,ty),t,fill=col,font=F(17),anchor='mm')
        bar(*c[0:3],2,(20,130,40),'S',3.6); bar(*c[3:6],2,(200,30,30),'F',3.6)
        for i in range(6): bar(*c[6+3*i:9+3*i],1.7,'black',str(i+1),3)
    im.save(path)


def L(x,z,h,ds):  # poses along a line
    a=math.radians(h); return [(x+math.sin(a)*d,z+math.cos(a)*d,h%360) for d in ds]
def mk(S,F,fs): 
    o=[*S,*F]
    for f in fs:o+=f
    return o
def base():
    out=[]
    # A: up the long side, down the other, then the diagonal
    for g1,g2,g3 in ((18,21.6,18),(21.6,18,18)):
        X=13.5
        l1=L(X,0,0,(-g1/2-13,-g1/2,g1/2)); l2=L(-X,0,180,(-g2/2,g2/2)); dg=L(0.5,-.5,-31,(-g3/2,g3/2,g3/2+9.5))
        out.append(('outside, outside, diagonal',mk(l1[0],dg[2],l1[1:]+l2+dg[:2])))
    # B: long side, diagonal, long side
    for g1,g2,g3 in ((18,18,21.6),(21.6,18,18)):
        X=14
        l1=L(X,0,0,(-g1/2-13,-g1/2,g1/2)); dg=L(0,0,148,(-g2/2,g2/2)); l3=L(-X,0,0,(-g3/2,g3/2,g3/2+11))
        out.append(('outside, diagonal, outside',mk(l1[0],l3[2],l1[1:]+dg+l3[:2])))
    # C: diagonal, long side, other diagonal
    X=15
    d1=L(1,0,30,(-9-11,-9,9)); l2=L(-X,0,180,(-10.8,10.8)); d2=L(1,0,-30,(-9,9,9+10))
    out.append(('diagonal, outside, diagonal',mk(d1[0],d2[2],d1[1:]+l2+d2[:2])))
    return out
def tr(c,mx,mz):
    o=[]
    for i in range(8):
        x,z,h=c[3*i:3*i+3]
        if mx: x,h=-x,-h
        if mz: z,h=-z,180-h
        o+=[x,z,h%360]
    return o


def table():
    src = open(CODE, encoding="utf-8").read()
    return [[float(v.strip().rstrip("f")) for v in m.split(",")] for m in re.findall(r"new\[\] \{ (.*?) \},", src)]


if __name__ == "__main__":
    if "--table" in sys.argv:
        for _, c in base():
            for mx, mz in ((0, 0), (1, 0), (0, 1), (1, 1)):
                print("new[] { " + ", ".join("%gf" % round(v, 2) for v in tr(c, mx, mz)) + " },")
    elif "--draw" in sys.argv:
        draw(table(), sys.argv[sys.argv.index("--draw") + 1], "The jump ring's courses", 5)
    else:
        wrong = 0
        for n, c in enumerate(table()):
            _, turns, near, length = track(c)
            bad = near or any(t[0] == "NO TURN" for t in turns)
            wrong += bool(bad)
            print(n, "FAIL" if bad else "ok", turns, near, "%d m" % length)
        sys.exit(1 if wrong else 0)
