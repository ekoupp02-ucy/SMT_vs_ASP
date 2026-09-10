% generation_policy: relaxed_fallback
:- not holds(p10,a0,11).
:- not holds(p6,a4,11).
:- not holdsbonds(p12,a6,a7,11).
:- not holdsbonds(p14,a1,a3,11).
:- not holdsbonds(p8,a2,a5,11).
time(0..10).
history(0..11).
