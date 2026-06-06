% MINIMAL reproducible noncausal divergence.
% t1 bonds free a,b (at p1) and outputs bonded a-b to p2.
% Goal: the bond a-b still exists at p2 at the final step (system fires, then idles).
ptarc(p1,t1,a).
ptarc(p1,t1,b).
tparcb(t1,p2,a,b).
holds(p1,a,0).
holds(p1,b,0).
time(0..2).
history(0..2).
:- not holdsbonds(p2,a,b,2).
