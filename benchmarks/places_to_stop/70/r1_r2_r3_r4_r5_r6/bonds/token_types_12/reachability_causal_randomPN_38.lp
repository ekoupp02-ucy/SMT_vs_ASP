% generation_policy: strict
:- not holds(p10,a0,11).
:- not holds(p2,a11,11).
:- not holds(p2,a5,11).
:- not holds(p2,a7,11).
:- not holdsbonds(p10,a10,a2,11).
:- not holdsbonds(p20,a3,a8,11).
:- not holdsbonds(p46,a4,a6,11).
:- not holdsbonds(p66,a1,a9,11).
time(0..10).
history(0..11).
