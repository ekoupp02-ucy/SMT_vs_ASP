% generation_policy: strict
:- not holds(p12,a1,16).
:- not holds(p12,a10,16).
:- not holds(p23,a6,16).
:- not holds(p5,a8,16).
:- not holdsbonds(p10,a4,a7,16).
:- not holdsbonds(p23,a15,a9,16).
:- not holdsbonds(p32,a0,a12,16).
:- not holdsbonds(p33,a14,a2,16).
:- not holdsbonds(p45,a3,a5,16).
:- not holdsbonds(p47,a11,a13,16).
time(0..15).
history(0..16).
