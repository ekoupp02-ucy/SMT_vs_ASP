 % L3a: a,b bonded at p1; t1 moves both (free arcs) to p2; bond travels
holdsbonds(p1,a,b,0).
ptarc(p1,t1,a).
ptarc(p1,t1,b).
tparc(t1,p2,a).
tparc(t1,p2,b).
time(0..1).
history(0..1).

:- not holdsbonds(p2,a,b,1).