% L5: build chain a-b-c, then OC-reverse t1 (orphan a, keep b-c),
%     then OC-reverse t2 (free b,c). Tests lastTrans on shared b twice + anti-flip.
ptarc(p1,t1,a).
ptarc(p1,t1,b).
tparcb(t1,p1,a,b).
ptarc(p1,t2,b).
ptarc(p1,t2,c).
tparcb(t2,p1,b,c).
holds(p1,a,0).
holds(p1,b,0).
holds(p1,c,0).
time(0..4).
history(0..4).
:- not holdsbonds(p1,a,b,1).   % t1 fired @0
:- not holdsbonds(p1,b,c,2).   % t2 fired @1
:- not holds(p1,a,3).          % OC-reverse t1 @2 -> a orphaned
:- not holdsbonds(p1,b,c,3).   % b-c still intact @3 (b stayed via still-connected)
:- not holds(p1,b,4).          % OC-reverse t2 @3 -> b freed
:- not holds(p1,c,4).          % c freed