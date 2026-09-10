% generation_policy: strict
:- not holds(p4,a4,21).
:- not holds(p6,a3,21).
:- not holdsbonds(p10,a2,a7,21).
:- not holdsbonds(p11,a0,a6,21).
:- not holdsbonds(p5,a1,a5,21).
time(0..20).
history(0..21).
