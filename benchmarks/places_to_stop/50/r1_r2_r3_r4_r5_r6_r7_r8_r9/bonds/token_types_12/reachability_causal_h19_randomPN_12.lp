% generation_policy: direct_relaxed_full
:- not holds(p0,a0,20).
:- not holds(p0,a10,20).
:- not holdsbonds(p0,a2,a3,20).
:- not holdsbonds(p3,a4,a5,20).
:- not holdsbonds(p47,a11,a6,20).
:- not holdsbonds(p7,a7,a9,20).
:- not holdsbonds(p9,a1,a8,20).
time(0..19).
history(0..20).
