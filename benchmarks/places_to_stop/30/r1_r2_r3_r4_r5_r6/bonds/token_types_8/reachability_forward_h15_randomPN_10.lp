% generation_policy: strict
:- not holds(p4,a4,16).
:- not holds(p6,a3,16).
:- not holdsbonds(p10,a2,a7,16).
:- not holdsbonds(p11,a0,a6,16).
:- not holdsbonds(p5,a1,a5,16).
time(0..15).
history(0..16).
