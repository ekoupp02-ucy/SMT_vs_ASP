% generation_policy: relaxed_fallback
:- not holds(p0,a1,11).
:- not holds(p11,a2,11).
:- not holds(p15,a6,11).
:- not holds(p5,a4,11).
:- not holdsbonds(p4,a3,a7,11).
:- not holdsbonds(p7,a0,a5,11).
time(0..10).
history(0..11).
