% generation_policy: relaxed_fallback
:- not holds(p4,a1,11).
:- not holds(p5,a3,11).
:- not holds(p6,a4,11).
:- not holdsbonds(p5,a0,a2,11).
:- not holdsbonds(p5,a0,a5,11).
:- not holdsbonds(p5,a2,a5,11).
time(0..10).
history(0..11).
