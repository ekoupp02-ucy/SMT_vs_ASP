% generation_policy: strict
:- not holds(p0,a0,20).
:- not holds(p2,a1,20).
:- not holdsbonds(p2,a5,a8,20).
:- not holdsbonds(p3,a2,a4,20).
:- not holdsbonds(p3,a6,a7,20).
:- not holdsbonds(p7,a3,a9,20).
time(0..19).
history(0..20).
