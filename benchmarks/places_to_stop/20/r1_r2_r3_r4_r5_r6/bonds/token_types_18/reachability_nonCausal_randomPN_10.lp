% generation_policy: direct_relaxed_full
:- not holds(p0,a0,11).
:- not holds(p0,a11,11).
:- not holds(p0,a2,11).
:- not holds(p11,a10,11).
:- not holds(p2,a3,11).
:- not holds(p2,a7,11).
:- not holds(p3,a14,11).
:- not holds(p3,a16,11).
:- not holds(p5,a17,11).
:- not holds(p5,a4,11).
:- not holds(p5,a5,11).
:- not holds(p5,a6,11).
:- not holdsbonds(p3,a15,a8,11).
:- not holdsbonds(p5,a1,a9,11).
:- not holdsbonds(p5,a12,a13,11).
time(0..10).
history(0..11).
