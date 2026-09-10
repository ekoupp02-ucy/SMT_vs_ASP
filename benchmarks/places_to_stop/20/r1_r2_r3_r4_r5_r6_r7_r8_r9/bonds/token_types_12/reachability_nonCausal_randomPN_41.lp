% generation_policy: direct_relaxed_full
:- not holds(p0,a11,11).
:- not holds(p10,a1,11).
:- not holds(p10,a3,11).
:- not holds(p4,a5,11).
:- not holds(p5,a6,11).
:- not holds(p6,a10,11).
:- not holdsbonds(p0,a8,a9,11).
:- not holdsbonds(p7,a4,a7,11).
:- not holdsbonds(p9,a0,a2,11).
time(0..10).
history(0..11).
