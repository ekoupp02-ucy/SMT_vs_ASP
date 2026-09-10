% generation_policy: relaxed_fallback
:- not holds(p0,a0,11).
:- not holds(p0,a11,11).
:- not holds(p0,a2,11).
:- not holds(p2,a3,11).
:- not holds(p4,a4,11).
:- not holds(p4,a8,11).
:- not holdsbonds(p26,a10,a13,11).
:- not holdsbonds(p31,a5,a9,11).
:- not holdsbonds(p66,a1,a7,11).
:- not holdsbonds(p67,a12,a6,11).
time(0..10).
history(0..11).
