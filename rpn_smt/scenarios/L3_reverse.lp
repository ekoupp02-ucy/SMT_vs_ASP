% L3b: travel forward THEN reverse; bond must return INTACT to p1
holdsbonds(p1,a,b,0).
ptarc(p1,t1,a).
ptarc(p1,t1,b).
tparc(t1,p2,a).
tparc(t1,p2,b).
time(0..2).
history(0..2).

:- not holdsbonds(p2,a,b,1).   % forces forward travel at step 0
:- not holdsbonds(p1,a,b,2).   % forces reverse at step 1, bond intact