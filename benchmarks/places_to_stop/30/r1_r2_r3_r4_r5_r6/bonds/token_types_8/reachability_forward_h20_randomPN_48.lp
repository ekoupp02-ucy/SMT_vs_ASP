% generation_policy: strict
:- not holds(p10,a2,21).
:- not holds(p12,a1,21).
:- not holds(p4,a4,21).
:- not holds(p7,a3,21).
:- not holdsbonds(p7,a5,a6,21).
:- not holdsbonds(p9,a0,a7,21).
time(0..20).
history(0..21).
