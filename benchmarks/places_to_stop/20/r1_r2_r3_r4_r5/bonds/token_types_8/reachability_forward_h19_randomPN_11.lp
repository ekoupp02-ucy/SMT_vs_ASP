% generation_policy: strict
:- not holds(p0,a1,20).
:- not holds(p15,a5,20).
:- not holdsbonds(p15,a3,a7,20).
:- not holdsbonds(p3,a4,a6,20).
:- not holdsbonds(p8,a0,a2,20).
time(0..19).
history(0..20).
