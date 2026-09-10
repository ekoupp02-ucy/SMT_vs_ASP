% generation_policy: strict
:- not holds(p0,a0,11).
:- not holds(p0,a10,11).
:- not holds(p0,a2,11).
:- not holds(p8,a1,11).
:- not holdsbonds(p1,a4,a8,11).
:- not holdsbonds(p3,a6,a7,11).
:- not holdsbonds(p5,a11,a9,11).
:- not holdsbonds(p7,a3,a5,11).
time(0..10).
history(0..11).
