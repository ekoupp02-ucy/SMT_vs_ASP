% generation_policy: direct_relaxed_full
:- not holds(p10,a5,11).
:- not holds(p22,a1,11).
:- not holdsbonds(p14,a3,a4,11).
:- not holdsbonds(p8,a0,a2,11).
time(0..10).
history(0..11).
