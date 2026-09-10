% generation_policy: direct_relaxed_full
:- not holds(p5,a1,11).
:- not holdsbonds(p11,a3,a7,11).
:- not holdsbonds(p21,a2,a4,11).
:- not holdsbonds(p21,a2,a5,11).
:- not holdsbonds(p26,a0,a6,11).
time(0..10).
history(0..11).
