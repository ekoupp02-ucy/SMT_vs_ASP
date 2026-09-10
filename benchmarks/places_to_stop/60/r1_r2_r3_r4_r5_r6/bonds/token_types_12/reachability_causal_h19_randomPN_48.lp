% generation_policy: direct_relaxed_full
:- not holds(p10,a1,20).
:- not holds(p2,a10,20).
:- not holds(p6,a5,20).
:- not holdsbonds(p10,a6,a7,20).
:- not holdsbonds(p13,a0,a4,20).
:- not holdsbonds(p15,a11,a2,20).
:- not holdsbonds(p15,a2,a3,20).
:- not holdsbonds(p18,a8,a9,20).
time(0..19).
history(0..20).
