% generation_policy: direct_relaxed_full
:- not holds(p12,a1,20).
:- not holds(p12,a10,20).
:- not holds(p23,a6,20).
:- not holds(p5,a8,20).
:- not holdsbonds(p10,a4,a7,20).
:- not holdsbonds(p23,a15,a9,20).
:- not holdsbonds(p32,a0,a12,20).
:- not holdsbonds(p33,a14,a2,20).
:- not holdsbonds(p45,a3,a5,20).
:- not holdsbonds(p47,a11,a13,20).
time(0..19).
history(0..20).
