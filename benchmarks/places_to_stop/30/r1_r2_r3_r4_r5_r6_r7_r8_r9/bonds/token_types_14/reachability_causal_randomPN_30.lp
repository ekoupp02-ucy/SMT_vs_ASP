% generation_policy: strict
:- not holds(p11,a0,11).
:- not holds(p11,a4,11).
:- not holds(p22,a6,11).
:- not holds(p27,a9,11).
:- not holdsbonds(p22,a2,a7,11).
:- not holdsbonds(p23,a12,a3,11).
:- not holdsbonds(p24,a10,a5,11).
:- not holdsbonds(p25,a1,a8,11).
:- not holdsbonds(p3,a11,a13,11).
time(0..10).
history(0..11).
