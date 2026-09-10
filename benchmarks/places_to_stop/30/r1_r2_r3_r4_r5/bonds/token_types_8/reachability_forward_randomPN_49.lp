% generation_policy: strict
:- not holds(p11,a4,11).
:- not holds(p5,a0,11).
:- not holdsbonds(p11,a5,a6,11).
:- not holdsbonds(p2,a1,a7,11).
:- not holdsbonds(p3,a2,a3,11).
time(0..10).
history(0..11).
