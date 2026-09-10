% generation_policy: strict
:- not holds(p0,a11,11).
:- not holds(p11,a5,11).
:- not holds(p5,a6,11).
:- not holds(p6,a2,11).
:- not holdsbonds(p10,a10,a8,11).
:- not holdsbonds(p21,a1,a4,11).
:- not holdsbonds(p28,a3,a7,11).
:- not holdsbonds(p30,a0,a13,11).
:- not holdsbonds(p6,a12,a9,11).
time(0..10).
history(0..11).
