% generation_policy: relaxed_fallback
:- not holds(p12,a5,11).
:- not holds(p2,a4,11).
:- not holds(p5,a3,11).
:- not holdsbonds(p12,a2,a7,11).
:- not holdsbonds(p13,a6,a8,11).
:- not holdsbonds(p13,a6,a9,11).
:- not holdsbonds(p2,a0,a1,11).
time(0..10).
history(0..11).
