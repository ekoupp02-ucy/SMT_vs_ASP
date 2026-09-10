% generation_policy: relaxed_fallback
:- not holds(p11,a2,11).
:- not holds(p5,a3,11).
:- not holdsbonds(p47,a1,a5,11).
:- not holdsbonds(p54,a0,a4,11).
time(0..10).
history(0..11).
