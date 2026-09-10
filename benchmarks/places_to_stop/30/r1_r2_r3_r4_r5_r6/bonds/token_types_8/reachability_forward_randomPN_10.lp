% generation_policy: strict
:- not holds(p4,a4,11).
:- not holds(p6,a3,11).
:- not holdsbonds(p10,a2,a7,11).
:- not holdsbonds(p11,a0,a6,11).
:- not holdsbonds(p5,a1,a5,11).
time(0..10).
history(0..11).
