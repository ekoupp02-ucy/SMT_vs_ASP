% L2a: t1 takes free a,b from p1, produces them BONDED at p2
ptarc(p1,t1,a).
ptarc(p1,t1,b).
tparcb(t1,p2,a,b).
holds(p1,a,0).
holds(p1,b,0).
time(0..1).
history(0..1).
% goal: bond (a,b) exists at p2 at step 1
:- not holdsbonds(p2,a,b,1).