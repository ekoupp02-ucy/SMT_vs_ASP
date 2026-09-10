% generation_policy: direct_relaxed_full
:- not holds(p0,a0,20).
:- not holds(p20,a5,20).
:- not holdsbonds(p10,a1,a6,20).
:- not holdsbonds(p12,a3,a7,20).
:- not holdsbonds(p7,a2,a4,20).
time(0..19).
history(0..20).
