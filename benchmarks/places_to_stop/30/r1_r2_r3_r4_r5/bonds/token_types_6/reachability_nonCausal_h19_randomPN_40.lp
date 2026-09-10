% generation_policy: strict
:- not holds(p4,a1,20).
:- not holdsbonds(p1,a2,a5,20).
:- not holdsbonds(p1,a3,a5,20).
:- not holdsbonds(p5,a0,a4,20).
time(0..19).
history(0..20).
