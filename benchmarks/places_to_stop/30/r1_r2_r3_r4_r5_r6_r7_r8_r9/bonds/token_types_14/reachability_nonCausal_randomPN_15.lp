% generation_policy: direct_relaxed_full
:- not holds(p0,a11,11).
:- not holds(p11,a13,11).
:- not holds(p17,a0,11).
:- not holds(p3,a10,11).
:- not holds(p5,a7,11).
:- not holds(p5,a9,11).
:- not holdsbonds(p2,a5,a8,11).
:- not holdsbonds(p3,a1,a6,11).
:- not holdsbonds(p4,a12,a2,11).
:- not holdsbonds(p5,a3,a4,11).
time(0..10).
history(0..11).
