% generation_policy: direct_relaxed_full
:- not holds(p0,a11,11).
:- not holds(p0,a2,11).
:- not holds(p0,a3,11).
:- not holds(p3,a1,11).
:- not holds(p5,a10,11).
:- not holds(p6,a5,11).
:- not holdsbonds(p0,a6,a7,11).
:- not holdsbonds(p38,a0,a4,11).
:- not holdsbonds(p5,a8,a9,11).
time(0..10).
history(0..11).
