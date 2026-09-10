% generation_policy: relaxed_fallback
:- not holds(p5,a3,11).
:- not holds(p6,a2,11).
:- not holdsbonds(p6,a0,a1,11).
time(0..10).
history(0..11).
