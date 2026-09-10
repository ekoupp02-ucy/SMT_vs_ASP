% generation_policy: strict
:- not holds(p10,a1,11).
:- not holds(p10,a11,11).
:- not holdsbonds(p11,a4,a9,11).
:- not holdsbonds(p25,a0,a8,11).
:- not holdsbonds(p33,a2,a7,11).
:- not holdsbonds(p36,a10,a5,11).
:- not holdsbonds(p42,a3,a6,11).
time(0..10).
history(0..11).
