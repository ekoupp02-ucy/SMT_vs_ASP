% generation_policy: relaxed_fallback
:- not holds(p5,a10,11).
:- not holds(p5,a11,11).
:- not holds(p5,a13,11).
:- not holds(p5,a4,11).
:- not holds(p5,a7,11).
:- not holds(p7,a6,11).
:- not holdsbonds(p10,a3,a8,11).
:- not holdsbonds(p18,a0,a1,11).
:- not holdsbonds(p18,a2,a5,11).
:- not holdsbonds(p5,a12,a9,11).
time(0..10).
history(0..11).
