% generation_policy: direct_relaxed_full
:- not holds(p11,a1,11).
:- not holds(p11,a3,11).
:- not holds(p12,a0,11).
:- not holds(p16,a4,11).
:- not holds(p3,a2,11).
:- not holds(p8,a5,11).
:- not holdsbonds(p11,a7,a9,11).
:- not holdsbonds(p27,a6,a8,11).
time(0..10).
history(0..11).
