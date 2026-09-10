% generation_policy: relaxed_fallback
:- not holds(p10,a2,11).
:- not holds(p2,a4,11).
:- not holdsbonds(p10,a0,a1,11).
:- not holdsbonds(p12,a5,a6,11).
:- not holdsbonds(p16,a3,a7,11).
time(0..10).
history(0..11).
