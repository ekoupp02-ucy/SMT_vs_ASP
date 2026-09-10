% generation_policy: strict
:- not holds(p11,a1,16).
:- not holds(p3,a6,16).
:- not holdsbonds(p11,a3,a7,16).
:- not holdsbonds(p11,a4,a5,16).
:- not holdsbonds(p4,a0,a2,16).
time(0..15).
history(0..16).
