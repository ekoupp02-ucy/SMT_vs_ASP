ptarc(p1,t1,a).
ptarc(p1,t1,b).
tparcb(t1,p1,a,b).
ptarc(p1,t2,b).
ptarc(p1,t2,c).
tparcb(t2,p1,b,c).
ptarc(p1,t3,c).
ptarc(p1,t3,d).
tparcb(t3,p1,c,d).
holds(p1,a,0).
holds(p1,b,0).
holds(p1,c,0).
holds(p1,d,0).
time(0..5).
history(0..5).
:- not holdsbonds(p1,b,c,1).
:- not holdsbonds(p1,a,b,2).
:- not holdsbonds(p1,b,c,2).
:- not holdsbonds(p1,a,b,3).
:- not holdsbonds(p1,b,c,3).
:- not holdsbonds(p1,c,d,3).
:- not holdsbonds(p1,a,b,4).
:- not holdsbonds(p1,c,d,4).
:- holdsbonds(p1,b,c,4).
:- not holdsbonds(p1,a,b,5).
:- holdsbonds(p1,c,d,5).