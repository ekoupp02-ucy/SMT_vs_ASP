% generation_policy: strict
:- not holds(p2,a1,21).
:- not holds(p2,a4,21).
:- not holdsbonds(p2,a3,a5,21).
:- not holdsbonds(p6,a6,a7,21).
:- not holdsbonds(p8,a0,a2,21).
time(0..20).
history(0..21).
