% generation_policy: relaxed_fallback
:- not holds(p2,a1,11).
:- not holds(p2,a4,11).
:- not holds(p3,a2,11).
:- not holds(p4,a0,11).
:- not holdsbonds(p3,a3,a5,11).
time(0..10).
history(0..11).
