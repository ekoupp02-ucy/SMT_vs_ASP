% generation_policy: strict
:- not holds(p0,a0,20).
:- not holds(p0,a2,20).
:- not holds(p0,a7,20).
:- not holds(p3,a3,20).
:- not holds(p3,a5,20).
:- not holds(p3,a9,20).
:- not holdsbonds(p3,a4,a6,20).
:- not holdsbonds(p6,a1,a8,20).
time(0..19).
history(0..20).
