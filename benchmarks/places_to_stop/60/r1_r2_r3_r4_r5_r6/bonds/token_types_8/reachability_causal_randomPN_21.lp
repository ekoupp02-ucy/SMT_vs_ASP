% generation_policy: strict
:- not holds(p10,a4,11).
:- not holds(p2,a3,11).
:- not holds(p20,a1,11).
:- not holds(p40,a0,11).
:- not holdsbonds(p2,a5,a7,11).
:- not holdsbonds(p5,a2,a6,11).
time(0..10).
history(0..11).
