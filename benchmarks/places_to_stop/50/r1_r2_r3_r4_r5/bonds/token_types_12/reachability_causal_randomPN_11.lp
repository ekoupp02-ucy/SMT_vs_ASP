% generation_policy: relaxed_fallback
:- not holds(p11,a1,11).
:- not holds(p35,a2,11).
:- not holds(p5,a10,11).
:- not holds(p5,a5,11).
:- not holdsbonds(p0,a4,a9,11).
:- not holdsbonds(p2,a0,a6,11).
:- not holdsbonds(p30,a11,a8,11).
:- not holdsbonds(p34,a3,a7,11).
time(0..10).
history(0..11).
