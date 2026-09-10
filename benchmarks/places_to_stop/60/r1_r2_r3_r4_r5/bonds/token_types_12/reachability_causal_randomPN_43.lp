% generation_policy: relaxed_fallback
:- not holds(p0,a0,11).
:- not holds(p0,a11,11).
:- not holds(p0,a6,11).
:- not holds(p21,a1,11).
:- not holds(p4,a4,11).
:- not holds(p7,a7,11).
:- not holdsbonds(p23,a10,a5,11).
:- not holdsbonds(p30,a2,a8,11).
:- not holdsbonds(p39,a3,a9,11).
time(0..10).
history(0..11).
