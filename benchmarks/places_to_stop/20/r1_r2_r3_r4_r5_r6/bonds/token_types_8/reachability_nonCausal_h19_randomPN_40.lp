% generation_policy: direct_relaxed_full
:- not holds(p0,a1,20).
:- not holds(p0,a3,20).
:- not holds(p10,a5,20).
:- not holds(p10,a7,20).
:- not holdsbonds(p4,a0,a2,20).
:- not holdsbonds(p7,a4,a6,20).
time(0..19).
history(0..20).
