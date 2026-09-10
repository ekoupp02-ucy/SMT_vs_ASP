% generation_policy: strict
:- not holds(p0,a0,20).
:- not holds(p0,a4,20).
:- not holds(p0,a7,20).
:- not holds(p1,a6,20).
:- not holds(p9,a8,20).
:- not holdsbonds(p9,a1,a5,20).
:- not holdsbonds(p9,a1,a9,20).
:- not holdsbonds(p9,a2,a3,20).
time(0..19).
history(0..20).
