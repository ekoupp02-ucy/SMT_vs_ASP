% generation_policy: strict
:- not holds(p11,a1,11).
:- not holds(p23,a6,11).
:- not holdsbonds(p1,a3,a7,11).
:- not holdsbonds(p20,a4,a5,11).
:- not holdsbonds(p4,a0,a2,11).
time(0..10).
history(0..11).
