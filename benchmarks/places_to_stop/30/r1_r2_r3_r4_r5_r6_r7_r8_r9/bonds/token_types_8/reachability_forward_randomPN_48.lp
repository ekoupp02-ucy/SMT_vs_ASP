% generation_policy: strict
:- not holds(p2,a3,11).
:- not holds(p3,a4,11).
:- not holdsbonds(p0,a1,a2,11).
:- not holdsbonds(p0,a1,a6,11).
:- not holdsbonds(p3,a0,a5,11).
:- not holdsbonds(p3,a5,a7,11).
time(0..10).
history(0..11).
