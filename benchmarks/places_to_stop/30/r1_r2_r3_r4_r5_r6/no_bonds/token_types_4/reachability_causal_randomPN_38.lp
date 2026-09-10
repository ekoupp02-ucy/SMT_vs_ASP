% generation_policy: relaxed_fallback
:- not holds(p11,a0,11).
:- not holds(p11,a3,11).
:- not holds(p3,a2,11).
:- not holds(p5,a1,11).
time(0..10).
history(0..11).
