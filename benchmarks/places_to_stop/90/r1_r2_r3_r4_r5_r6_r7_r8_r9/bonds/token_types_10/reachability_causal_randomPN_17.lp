% generation_policy: strict
:- not holds(p10,a4,11).
:- not holds(p5,a6,11).
:- not holdsbonds(p10,a1,a3,11).
:- not holdsbonds(p11,a2,a7,11).
:- not holdsbonds(p28,a8,a9,11).
:- not holdsbonds(p32,a0,a5,11).
time(0..10).
history(0..11).
