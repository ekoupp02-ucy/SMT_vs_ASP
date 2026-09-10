% generation_policy: strict
:- not holds(p4,a1,21).
:- not holds(p5,a3,21).
:- not holds(p6,a4,21).
:- not holdsbonds(p5,a0,a2,21).
:- not holdsbonds(p5,a0,a5,21).
:- not holdsbonds(p5,a2,a5,21).
time(0..20).
history(0..21).
