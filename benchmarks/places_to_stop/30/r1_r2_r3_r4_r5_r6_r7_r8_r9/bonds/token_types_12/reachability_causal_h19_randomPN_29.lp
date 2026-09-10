% generation_policy: direct_relaxed_full
:- not holds(p0,a1,20).
:- not holds(p0,a4,20).
:- not holds(p5,a9,20).
:- not holds(p7,a7,20).
:- not holdsbonds(p0,a10,a5,20).
:- not holdsbonds(p10,a3,a8,20).
:- not holdsbonds(p12,a2,a6,20).
:- not holdsbonds(p6,a0,a11,20).
time(0..19).
history(0..20).
