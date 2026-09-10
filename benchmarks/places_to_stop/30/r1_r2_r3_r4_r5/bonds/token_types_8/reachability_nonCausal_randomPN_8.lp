% generation_policy: direct_relaxed_full
:- not holds(p10,a1,11).
:- not holds(p14,a2,11).
:- not holds(p23,a4,11).
:- not holds(p3,a6,11).
:- not holdsbonds(p13,a3,a5,11).
:- not holdsbonds(p6,a0,a7,11).
time(0..10).
history(0..11).
