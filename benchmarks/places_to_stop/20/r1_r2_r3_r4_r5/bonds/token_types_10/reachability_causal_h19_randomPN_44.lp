% generation_policy: direct_relaxed_full
:- not holds(p0,a0,20).
:- not holds(p0,a2,20).
:- not holds(p10,a5,20).
:- not holds(p11,a8,20).
:- not holdsbonds(p0,a3,a7,20).
:- not holdsbonds(p11,a4,a9,20).
:- not holdsbonds(p15,a1,a6,20).
time(0..19).
history(0..20).
