% generation_policy: relaxed_fallback
:- not holds(p3,a1,11).
:- not holds(p5,a0,11).
:- not holdsbonds(p11,a2,a4,11).
:- not holdsbonds(p26,a3,a5,11).
time(0..10).
history(0..11).
