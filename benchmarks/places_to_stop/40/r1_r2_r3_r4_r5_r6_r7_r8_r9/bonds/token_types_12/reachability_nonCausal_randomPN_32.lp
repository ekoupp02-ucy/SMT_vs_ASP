% generation_policy: direct_relaxed_full
:- not holds(p11,a11,11).
:- not holds(p2,a7,11).
:- not holds(p4,a3,11).
:- not holdsbonds(p10,a1,a5,11).
:- not holdsbonds(p12,a10,a2,11).
:- not holdsbonds(p16,a6,a8,11).
:- not holdsbonds(p24,a0,a9,11).
:- not holdsbonds(p24,a4,a9,11).
time(0..10).
history(0..11).
