% generation_policy: relaxed_fallback
:- not holds(p11,a1,11).
:- not holds(p2,a0,11).
:- not holds(p2,a3,11).
:- not holds(p34,a2,11).
time(0..10).
history(0..11).
