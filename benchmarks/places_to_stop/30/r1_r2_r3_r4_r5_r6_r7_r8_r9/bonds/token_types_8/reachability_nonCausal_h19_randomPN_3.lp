% generation_policy: direct_relaxed_full
:- not holds(p0,a1,20).
:- not holds(p0,a4,20).
:- not holdsbonds(p0,a3,a5,20).
:- not holdsbonds(p4,a0,a2,20).
:- not holdsbonds(p9,a6,a7,20).
time(0..19).
history(0..20).
