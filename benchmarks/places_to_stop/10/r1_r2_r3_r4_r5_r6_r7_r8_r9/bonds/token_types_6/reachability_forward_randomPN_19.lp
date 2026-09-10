% generation_policy: strict
:- not holds(p1,a4,11).
:- not holds(p4,a1,11).
:- not holds(p5,a2,11).
:- not holdsbonds(p3,a0,a5,11).
:- not holdsbonds(p3,a3,a5,11).
time(0..10).
history(0..11).
