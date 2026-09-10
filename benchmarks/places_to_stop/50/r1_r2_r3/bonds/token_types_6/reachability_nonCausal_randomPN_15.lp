% generation_policy: direct_relaxed_full
:- not holds(p11,a1,11).
:- not holds(p11,a4,11).
:- not holds(p2,a5,11).
:- not holds(p4,a2,11).
:- not holdsbonds(p0,a0,a3,11).
time(0..10).
history(0..11).
