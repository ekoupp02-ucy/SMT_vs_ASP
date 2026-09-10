% generation_policy: direct_relaxed_full
:- not holds(p0,a0,20).
:- not holds(p10,a9,20).
:- not holdsbonds(p0,a2,a6,20).
:- not holdsbonds(p21,a4,a7,20).
:- not holdsbonds(p5,a3,a8,20).
:- not holdsbonds(p7,a1,a5,20).
time(0..19).
history(0..20).
