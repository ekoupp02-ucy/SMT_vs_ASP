% generation_policy: strict
:- not holds(p0,a1,20).
:- not holds(p0,a3,20).
:- not holds(p0,a5,20).
:- not holds(p6,a2,20).
:- not holds(p7,a0,20).
:- not holds(p8,a4,20).
:- not holdsbonds(p7,a6,a7,20).
:- not holdsbonds(p8,a8,a9,20).
time(0..19).
history(0..20).
