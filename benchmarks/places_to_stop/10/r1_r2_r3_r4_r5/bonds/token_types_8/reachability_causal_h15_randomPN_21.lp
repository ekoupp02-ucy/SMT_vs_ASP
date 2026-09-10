% generation_policy: strict
:- not holds(p0,a0,16).
:- not holds(p0,a3,16).
:- not holds(p3,a4,16).
:- not holds(p3,a7,16).
:- not holds(p7,a2,16).
:- not holdsbonds(p6,a1,a5,16).
:- not holdsbonds(p6,a5,a6,16).
time(0..15).
history(0..16).
