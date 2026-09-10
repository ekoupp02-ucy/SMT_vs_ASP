% generation_policy: strict
:- not holds(p11,a1,11).
:- not holds(p11,a10,11).
:- not holds(p23,a4,11).
:- not holds(p40,a9,11).
:- not holds(p43,a3,11).
:- not holds(p5,a5,11).
:- not holds(p5,a6,11).
:- not holds(p7,a2,11).
:- not holdsbonds(p11,a11,a8,11).
:- not holdsbonds(p16,a0,a7,11).
time(0..10).
history(0..11).
