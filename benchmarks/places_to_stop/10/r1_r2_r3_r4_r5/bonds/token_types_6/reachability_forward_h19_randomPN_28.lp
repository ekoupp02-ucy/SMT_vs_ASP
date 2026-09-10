% generation_policy: strict
:- not holds(p5,a5,20).
:- not holds(p9,a1,20).
:- not holdsbonds(p1,a2,a4,20).
:- not holdsbonds(p9,a0,a3,20).
time(0..19).
history(0..20).
