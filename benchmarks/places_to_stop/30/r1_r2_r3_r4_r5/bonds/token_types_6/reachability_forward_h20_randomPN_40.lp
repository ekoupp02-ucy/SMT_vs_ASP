% generation_policy: strict
:- not holds(p4,a1,21).
:- not holdsbonds(p1,a2,a5,21).
:- not holdsbonds(p1,a3,a5,21).
:- not holdsbonds(p5,a0,a4,21).
time(0..20).
history(0..21).
