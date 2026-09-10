% generation_policy: strict
:- not holds(p0,a0,11).
:- not holds(p10,a10,11).
:- not holds(p2,a11,11).
:- not holds(p5,a7,11).
:- not holdsbonds(p0,a3,a4,11).
:- not holdsbonds(p10,a13,a5,11).
:- not holdsbonds(p10,a13,a8,11).
:- not holdsbonds(p13,a2,a9,11).
:- not holdsbonds(p61,a1,a6,11).
:- not holdsbonds(p61,a12,a6,11).
time(0..10).
history(0..11).
