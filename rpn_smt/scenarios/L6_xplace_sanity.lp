% L6a: t1 takes free a,b from pa, bonds them, outputs to pb.
% OC-reverse t1: bond breaks, a and b must return FREE to pa (not pb).
ptarc(pa,t1,a).
ptarc(pa,t1,b).
tparcb(t1,pb,a,b).
holds(pa,a,0).
holds(pa,b,0).
time(0..2).
history(0..2).
:- not holdsbonds(pb,a,b,1).   % t1 fired: a-b bonded at pb
:- not holds(pa,a,2).          % OC-reverse t1: a back at pa, free
:- not holds(pa,b,2).          % b back at pa, free