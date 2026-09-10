% generation_policy: direct_relaxed_full
:- not holds(p4,a4,20).
:- not holds(p6,a3,20).
:- not holdsbonds(p10,a2,a7,20).
:- not holdsbonds(p11,a0,a6,20).
:- not holdsbonds(p5,a1,a5,20).
time(0..19).
history(0..20).
