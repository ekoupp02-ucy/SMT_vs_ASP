% generation_policy: strict
:- not holds(p0,a0,11).
:- not holds(p0,a4,11).
:- not holds(p4,a5,11).
:- not holds(p4,a9,11).
:- not holdsbonds(p0,a1,a6,11).
:- not holdsbonds(p0,a2,a8,11).
:- not holdsbonds(p1,a3,a7,11).
time(0..10).
history(0..11).
