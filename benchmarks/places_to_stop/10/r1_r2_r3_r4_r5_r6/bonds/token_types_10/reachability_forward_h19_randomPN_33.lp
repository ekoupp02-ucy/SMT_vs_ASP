% generation_policy: strict
:- not holds(p0,a0,20).
:- not holds(p2,a2,20).
:- not holds(p4,a1,20).
:- not holds(p4,a6,20).
:- not holds(p8,a3,20).
:- not holds(p8,a8,20).
:- not holdsbonds(p8,a4,a9,20).
:- not holdsbonds(p9,a5,a7,20).
time(0..19).
history(0..20).
