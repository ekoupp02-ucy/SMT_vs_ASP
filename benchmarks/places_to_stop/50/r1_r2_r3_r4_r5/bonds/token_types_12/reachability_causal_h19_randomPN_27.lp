% generation_policy: direct_relaxed_full
:- not holds(p10,a2,20).
:- not holds(p12,a3,20).
:- not holds(p3,a5,20).
:- not holds(p7,a1,20).
:- not holdsbonds(p10,a7,a9,20).
:- not holdsbonds(p22,a11,a4,20).
:- not holdsbonds(p34,a6,a8,20).
:- not holdsbonds(p6,a0,a10,20).
time(0..19).
history(0..20).
