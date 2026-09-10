% generation_policy: strict
:- not holds(p16,a4,16).
:- not holds(p3,a8,16).
:- not holds(p4,a1,16).
:- not holdsbonds(p18,a2,a3,16).
:- not holdsbonds(p18,a2,a9,16).
:- not holdsbonds(p23,a5,a7,16).
:- not holdsbonds(p7,a0,a6,16).
time(0..15).
history(0..16).
