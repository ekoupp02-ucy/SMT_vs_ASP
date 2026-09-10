% generation_policy: strict
:- not holds(p0,a11,21).
:- not holds(p11,a10,21).
:- not holds(p21,a14,21).
:- not holds(p21,a9,21).
:- not holdsbonds(p0,a12,a13,21).
:- not holdsbonds(p12,a0,a1,21).
:- not holdsbonds(p13,a15,a5,21).
:- not holdsbonds(p18,a6,a7,21).
:- not holdsbonds(p28,a2,a4,21).
:- not holdsbonds(p38,a3,a8,21).
time(0..20).
history(0..21).
