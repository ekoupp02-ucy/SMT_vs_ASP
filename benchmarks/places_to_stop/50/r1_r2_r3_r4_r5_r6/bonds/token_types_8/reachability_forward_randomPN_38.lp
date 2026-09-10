% generation_policy: strict
:- not holds(p3,a2,11).
:- not holdsbonds(p2,a4,a6,11).
:- not holdsbonds(p2,a4,a7,11).
:- not holdsbonds(p2,a6,a7,11).
:- not holdsbonds(p20,a3,a5,11).
:- not holdsbonds(p42,a0,a1,11).
time(0..10).
history(0..11).
