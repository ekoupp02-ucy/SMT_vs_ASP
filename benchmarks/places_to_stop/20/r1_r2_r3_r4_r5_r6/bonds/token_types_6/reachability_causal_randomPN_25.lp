% generation_policy: strict
:- not holds(p5,a1,11).
:- not holds(p5,a3,11).
:- not holds(p7,a2,11).
:- not holds(p7,a4,11).
:- not holdsbonds(p5,a0,a5,11).
time(0..10).
history(0..11).
