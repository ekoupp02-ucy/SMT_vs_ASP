% generation_policy: strict
:- not holds(p5,a3,16).
:- not holds(p7,a4,16).
:- not holdsbonds(p10,a2,a5,16).
:- not holdsbonds(p20,a1,a7,16).
:- not holdsbonds(p45,a0,a6,16).
time(0..15).
history(0..16).
