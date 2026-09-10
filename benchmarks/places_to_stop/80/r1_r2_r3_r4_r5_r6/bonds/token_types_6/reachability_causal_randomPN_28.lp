% generation_policy: relaxed_fallback
:- not holds(p10,a4,11).
:- not holds(p3,a3,11).
:- not holdsbonds(p12,a1,a5,11).
:- not holdsbonds(p9,a0,a2,11).
time(0..10).
history(0..11).
