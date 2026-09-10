% generation_policy: strict
:- not holds(p3,a6,16).
:- not holds(p6,a5,16).
:- not holds(p7,a3,16).
:- not holds(p8,a1,16).
:- not holdsbonds(p1,a7,a8,16).
:- not holdsbonds(p3,a0,a2,16).
:- not holdsbonds(p8,a4,a9,16).
time(0..15).
history(0..16).
