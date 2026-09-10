% generation_policy: strict
:- not holds(p0,a0,11).
:- not holds(p0,a1,11).
:- not holds(p0,a2,11).
:- not holds(p2,a4,11).
:- not holds(p4,a7,11).
:- not holds(p8,a3,11).
:- not holdsbonds(p1,a5,a6,11).
:- not holdsbonds(p8,a8,a9,11).
time(0..10).
history(0..11).
