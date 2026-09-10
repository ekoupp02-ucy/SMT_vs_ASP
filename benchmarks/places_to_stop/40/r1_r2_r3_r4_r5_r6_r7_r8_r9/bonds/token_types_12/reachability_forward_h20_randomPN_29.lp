% generation_policy: strict
:- not holds(p11,a3,21).
:- not holds(p12,a10,21).
:- not holds(p23,a11,21).
:- not holds(p33,a5,21).
:- not holdsbonds(p23,a2,a8,21).
:- not holdsbonds(p23,a4,a9,21).
:- not holdsbonds(p3,a1,a7,21).
:- not holdsbonds(p6,a0,a6,21).
time(0..20).
history(0..21).
