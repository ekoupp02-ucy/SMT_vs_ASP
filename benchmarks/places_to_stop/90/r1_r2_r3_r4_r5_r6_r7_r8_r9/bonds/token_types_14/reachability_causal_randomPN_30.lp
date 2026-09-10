% generation_policy: relaxed_fallback
:- not holds(p0,a11,11).
:- not holds(p13,a13,11).
:- not holds(p2,a0,11).
:- not holds(p2,a10,11).
:- not holdsbonds(p12,a3,a9,11).
:- not holdsbonds(p2,a1,a8,11).
:- not holdsbonds(p4,a12,a7,11).
:- not holdsbonds(p42,a4,a6,11).
:- not holdsbonds(p5,a2,a5,11).
time(0..10).
history(0..11).
