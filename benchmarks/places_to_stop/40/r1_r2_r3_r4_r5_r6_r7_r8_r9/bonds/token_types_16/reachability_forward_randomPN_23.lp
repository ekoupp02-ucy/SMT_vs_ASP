% generation_policy: strict
:- not holds(p0,a11,11).
:- not holds(p11,a10,11).
:- not holds(p21,a14,11).
:- not holds(p21,a9,11).
:- not holdsbonds(p0,a12,a13,11).
:- not holdsbonds(p12,a0,a1,11).
:- not holdsbonds(p13,a15,a5,11).
:- not holdsbonds(p18,a6,a7,11).
:- not holdsbonds(p28,a2,a4,11).
:- not holdsbonds(p38,a3,a8,11).
time(0..10).
history(0..11).
