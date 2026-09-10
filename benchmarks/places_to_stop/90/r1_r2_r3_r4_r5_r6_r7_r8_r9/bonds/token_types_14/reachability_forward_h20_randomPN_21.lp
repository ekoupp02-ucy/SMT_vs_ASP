% generation_policy: strict
:- not holds(p0,a0,21).
:- not holds(p10,a10,21).
:- not holds(p2,a11,21).
:- not holds(p5,a7,21).
:- not holdsbonds(p0,a3,a4,21).
:- not holdsbonds(p10,a13,a5,21).
:- not holdsbonds(p10,a13,a8,21).
:- not holdsbonds(p13,a2,a9,21).
:- not holdsbonds(p9,a1,a6,21).
:- not holdsbonds(p9,a12,a6,21).
time(0..20).
history(0..21).
