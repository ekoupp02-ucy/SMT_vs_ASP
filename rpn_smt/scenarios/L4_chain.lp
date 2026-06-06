% L4a: t1 bonds free a,b; t2 bonds (bonded) b with free c => chain a-b-c, all at p1
ptarc(p1,t1,a).
ptarc(p1,t1,b).
tparcb(t1,p1,a,b).
ptarc(p1,t2,b).
ptarc(p1,t2,c).
tparcb(t2,p1,b,c).
holds(p1,a,0).
holds(p1,b,0).
holds(p1,c,0).
time(0..2).
history(0..2).
:- not holdsbonds(p1,b,c,2).   % chain built (t1 step0, t2 step1)