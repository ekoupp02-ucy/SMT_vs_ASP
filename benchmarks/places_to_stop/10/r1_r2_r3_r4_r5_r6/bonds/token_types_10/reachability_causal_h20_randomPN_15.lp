% generation_policy: strict
:- not holds(p0,a0,21).
:- not holds(p0,a4,21).
:- not holds(p4,a5,21).
:- not holds(p4,a9,21).
:- not holdsbonds(p0,a1,a6,21).
:- not holdsbonds(p0,a2,a8,21).
:- not holdsbonds(p1,a3,a7,21).
time(0..20).
history(0..21).
