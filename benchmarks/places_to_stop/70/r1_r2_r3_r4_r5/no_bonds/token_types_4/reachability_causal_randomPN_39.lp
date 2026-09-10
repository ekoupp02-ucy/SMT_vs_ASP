% generation_policy: relaxed_fallback
:- not holds(p12,a1,11).
:- not holds(p23,a0,11).
:- not holds(p33,a2,11).
:- not holds(p5,a3,11).
time(0..10).
history(0..11).
