% generation_policy: relaxed_fallback
:- not holds(p10,a1,11).
:- not holds(p2,a0,11).
:- not holds(p2,a5,11).
:- not holds(p5,a2,11).
:- not holdsbonds(p19,a3,a4,11).
time(0..10).
history(0..11).
