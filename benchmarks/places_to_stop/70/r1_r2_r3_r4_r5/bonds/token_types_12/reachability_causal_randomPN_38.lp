% generation_policy: relaxed_fallback
:- not holds(p12,a1,11).
:- not holds(p12,a11,11).
:- not holds(p2,a2,11).
:- not holds(p2,a9,11).
:- not holds(p3,a7,11).
:- not holds(p34,a8,11).
:- not holdsbonds(p12,a10,a4,11).
:- not holdsbonds(p27,a3,a5,11).
:- not holdsbonds(p69,a0,a6,11).
time(0..10).
history(0..11).
