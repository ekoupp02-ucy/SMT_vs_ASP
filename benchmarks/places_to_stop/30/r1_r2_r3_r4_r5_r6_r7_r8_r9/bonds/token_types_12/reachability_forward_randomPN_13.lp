% generation_policy: strict
:- not holds(p0,a0,11).
:- not holds(p0,a11,11).
:- not holds(p0,a3,11).
:- not holds(p0,a4,11).
:- not holds(p2,a8,11).
:- not holdsbonds(p0,a1,a2,11).
:- not holdsbonds(p0,a1,a7,11).
:- not holdsbonds(p2,a5,a9,11).
:- not holdsbonds(p25,a10,a6,11).
time(0..10).
history(0..11).
