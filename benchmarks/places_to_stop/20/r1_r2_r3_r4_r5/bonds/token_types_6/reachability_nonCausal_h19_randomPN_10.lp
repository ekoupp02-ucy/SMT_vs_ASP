% generation_policy: strict
:- not holds(p10,a1,20).
:- not holds(p14,a3,20).
:- not holdsbonds(p10,a2,a4,20).
:- not holdsbonds(p19,a0,a5,20).
time(0..19).
history(0..20).
