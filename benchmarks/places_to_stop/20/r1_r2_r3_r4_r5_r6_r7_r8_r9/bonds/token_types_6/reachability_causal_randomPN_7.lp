% generation_policy: relaxed_fallback
:- not holds(p4,a2,11).
:- not holdsbonds(p5,a0,a4,11).
:- not holdsbonds(p5,a1,a4,11).
:- not holdsbonds(p8,a3,a5,11).
time(0..10).
history(0..11).
