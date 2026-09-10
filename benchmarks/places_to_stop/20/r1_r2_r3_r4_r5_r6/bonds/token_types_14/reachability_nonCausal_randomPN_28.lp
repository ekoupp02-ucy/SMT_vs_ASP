% generation_policy: direct_relaxed_full
:- not holds(p11,a4,11).
:- not holds(p4,a1,11).
:- not holds(p7,a8,11).
:- not holds(p8,a13,11).
:- not holdsbonds(p11,a3,a6,11).
:- not holdsbonds(p14,a10,a11,11).
:- not holdsbonds(p16,a0,a2,11).
:- not holdsbonds(p19,a12,a9,11).
:- not holdsbonds(p8,a5,a7,11).
time(0..10).
history(0..11).
