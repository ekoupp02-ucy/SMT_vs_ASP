% generation_policy: direct_relaxed_full
:- not holds(p11,a1,11).
:- not holds(p9,a6,11).
:- not holdsbonds(p11,a3,a7,11).
:- not holdsbonds(p14,a4,a5,11).
:- not holdsbonds(p4,a0,a2,11).
time(0..10).
history(0..11).
