% generation_policy: strict
:- not holds(p11,a1,11).
:- not holds(p12,a11,11).
:- not holds(p12,a15,11).
:- not holds(p21,a3,11).
:- not holds(p26,a4,11).
:- not holds(p36,a10,11).
:- not holds(p36,a7,11).
:- not holdsbonds(p22,a2,a5,11).
:- not holdsbonds(p24,a13,a8,11).
:- not holdsbonds(p26,a12,a9,11).
:- not holdsbonds(p28,a0,a6,11).
time(0..10).
history(0..11).
