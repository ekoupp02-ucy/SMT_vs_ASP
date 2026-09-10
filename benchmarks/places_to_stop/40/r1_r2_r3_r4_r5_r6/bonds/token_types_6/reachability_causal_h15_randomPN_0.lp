% generation_policy: strict
:- not holds(p4,a0,16).
:- not holdsbonds(p3,a1,a2,16).
:- not holdsbonds(p3,a1,a4,16).
:- not holdsbonds(p3,a2,a5,16).
:- not holdsbonds(p3,a3,a4,16).
time(0..15).
history(0..16).
