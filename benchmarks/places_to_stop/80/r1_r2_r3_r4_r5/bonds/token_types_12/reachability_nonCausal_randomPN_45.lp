% generation_policy: strict
:- not holds(p11,a2,11).
:- not holds(p11,a4,11).
:- not holds(p2,a7,11).
:- not holds(p8,a9,11).
:- not holdsbonds(p13,a10,a11,11).
:- not holdsbonds(p30,a1,a8,11).
:- not holdsbonds(p8,a0,a5,11).
:- not holdsbonds(p9,a3,a6,11).
time(0..10).
history(0..11).
