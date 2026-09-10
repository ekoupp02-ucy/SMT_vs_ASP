% generation_policy: direct_relaxed_full
:- not holds(p0,a0,20).
:- not holds(p0,a1,20).
:- not holds(p0,a3,20).
:- not holds(p10,a2,20).
:- not holds(p9,a8,20).
:- not holds(p9,a9,20).
:- not holdsbonds(p0,a10,a7,20).
:- not holdsbonds(p0,a4,a6,20).
:- not holdsbonds(p9,a11,a5,20).
time(0..19).
history(0..20).
