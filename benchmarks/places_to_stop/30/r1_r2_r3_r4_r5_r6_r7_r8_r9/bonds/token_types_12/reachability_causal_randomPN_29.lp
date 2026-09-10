% generation_policy: relaxed_fallback
:- not holds(p0,a1,11).
:- not holds(p0,a4,11).
:- not holds(p5,a9,11).
:- not holds(p7,a7,11).
:- not holdsbonds(p0,a10,a5,11).
:- not holdsbonds(p10,a3,a8,11).
:- not holdsbonds(p12,a2,a6,11).
:- not holdsbonds(p19,a0,a11,11).
time(0..10).
history(0..11).
