% generation_policy: relaxed_fallback
:- not holds(p11,a1,11).
:- not holds(p23,a9,11).
:- not holdsbonds(p14,a2,a4,11).
:- not holdsbonds(p24,a3,a5,11).
:- not holdsbonds(p44,a0,a6,11).
:- not holdsbonds(p51,a7,a8,11).
time(0..10).
history(0..11).
