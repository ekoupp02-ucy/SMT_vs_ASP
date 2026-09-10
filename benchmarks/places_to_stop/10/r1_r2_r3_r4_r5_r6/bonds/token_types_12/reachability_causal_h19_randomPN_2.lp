% generation_policy: direct_relaxed_full
:- not holds(p0,a0,20).
:- not holds(p0,a10,20).
:- not holds(p0,a2,20).
:- not holds(p8,a1,20).
:- not holdsbonds(p1,a4,a8,20).
:- not holdsbonds(p3,a6,a7,20).
:- not holdsbonds(p5,a11,a9,20).
:- not holdsbonds(p6,a3,a5,20).
time(0..19).
history(0..20).
