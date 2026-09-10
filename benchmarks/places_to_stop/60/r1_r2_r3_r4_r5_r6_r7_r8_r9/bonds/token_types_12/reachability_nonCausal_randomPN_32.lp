% generation_policy: direct_relaxed_full
:- not holds(p11,a1,11).
:- not holds(p2,a2,11).
:- not holds(p2,a4,11).
:- not holds(p3,a8,11).
:- not holdsbonds(p16,a10,a7,11).
:- not holdsbonds(p20,a6,a9,11).
:- not holdsbonds(p36,a11,a5,11).
:- not holdsbonds(p4,a0,a3,11).
time(0..10).
history(0..11).
