% generation_policy: strict
:- not holds(p0,a0,20).
:- not holds(p0,a3,20).
:- not holds(p3,a4,20).
:- not holds(p7,a2,20).
:- not holds(p8,a7,20).
:- not holdsbonds(p6,a1,a5,20).
:- not holdsbonds(p6,a5,a6,20).
time(0..19).
history(0..20).
