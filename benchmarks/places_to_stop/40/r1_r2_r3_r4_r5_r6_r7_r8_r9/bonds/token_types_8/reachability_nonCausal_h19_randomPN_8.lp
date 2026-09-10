% generation_policy: direct_relaxed_full
:- not holds(p0,a1,20).
:- not holds(p0,a5,20).
:- not holds(p0,a7,20).
:- not holds(p10,a2,20).
:- not holdsbonds(p10,a0,a4,20).
:- not holdsbonds(p12,a3,a6,20).
time(0..19).
history(0..20).
