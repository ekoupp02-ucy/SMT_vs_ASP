% generation_policy: direct_relaxed_full
:- not holds(p0,a1,20).
:- not holds(p10,a2,20).
:- not holds(p13,a10,20).
:- not holds(p14,a0,20).
:- not holds(p2,a7,20).
:- not holds(p2,a9,20).
:- not holdsbonds(p10,a4,a8,20).
:- not holdsbonds(p13,a3,a6,20).
:- not holdsbonds(p14,a11,a5,20).
time(0..19).
history(0..20).
