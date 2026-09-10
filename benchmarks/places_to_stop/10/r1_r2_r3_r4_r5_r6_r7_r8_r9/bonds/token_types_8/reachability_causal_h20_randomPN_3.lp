% generation_policy: strict
:- not holds(p0,a1,21).
:- not holds(p0,a2,21).
:- not holds(p2,a3,21).
:- not holds(p2,a7,21).
:- not holds(p7,a4,21).
:- not holdsbonds(p3,a0,a5,21).
:- not holdsbonds(p3,a5,a6,21).
time(0..20).
history(0..21).
