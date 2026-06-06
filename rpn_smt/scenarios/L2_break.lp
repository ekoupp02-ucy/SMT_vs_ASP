% L2b: force forward-create THEN reverse, observe a returns free to p1
ptarc(p1,t1,a).
ptarc(p1,t1,b).
tparcb(t1,p2,a,b).
holds(p1,a,0).
holds(p1,b,0).
time(0..2).
history(0..2).
% goal 1: bond was created at step 1 (forces t1 to fire at step 0)
:- not holdsbonds(p2,a,b,1).
% goal 2: a is back FREE at p1 at step 2 (forces a reversal at step 1)
:- not holds(p1,a,2).