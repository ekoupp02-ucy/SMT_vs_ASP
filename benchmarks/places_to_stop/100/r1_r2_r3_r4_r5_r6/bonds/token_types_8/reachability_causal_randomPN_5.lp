% generation_policy: strict
:- not holds(p5,a3,11).
:- not holds(p7,a4,11).
:- not holdsbonds(p10,a2,a5,11).
:- not holdsbonds(p20,a1,a7,11).
:- not holdsbonds(p45,a0,a6,11).
time(0..10).
history(0..11).
