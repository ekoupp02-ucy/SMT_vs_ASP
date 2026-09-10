% generation_policy: strict
:- not holds(p0,a0,11).
:- not holds(p0,a3,11).
:- not holds(p3,a4,11).
:- not holds(p7,a2,11).
:- not holds(p8,a7,11).
:- not holdsbonds(p6,a1,a5,11).
:- not holdsbonds(p6,a5,a6,11).
time(0..10).
history(0..11).
