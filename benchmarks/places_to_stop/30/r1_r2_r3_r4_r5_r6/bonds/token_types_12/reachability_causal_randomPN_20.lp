% generation_policy: strict
:- not holds(p0,a2,11).
:- not holds(p0,a5,11).
:- not holds(p2,a1,11).
:- not holds(p2,a10,11).
:- not holdsbonds(p0,a8,a9,11).
:- not holdsbonds(p2,a0,a3,11).
:- not holdsbonds(p4,a6,a7,11).
:- not holdsbonds(p9,a11,a4,11).
time(0..10).
history(0..11).
