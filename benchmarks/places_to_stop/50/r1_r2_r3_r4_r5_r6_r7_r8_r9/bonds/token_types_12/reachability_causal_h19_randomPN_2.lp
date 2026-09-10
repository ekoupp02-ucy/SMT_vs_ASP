% generation_policy: direct_relaxed_full
:- not holds(p0,a0,20).
:- not holds(p0,a5,20).
:- not holdsbonds(p0,a3,a4,20).
:- not holdsbonds(p15,a6,a7,20).
:- not holdsbonds(p20,a1,a10,20).
:- not holdsbonds(p46,a2,a8,20).
:- not holdsbonds(p47,a11,a9,20).
time(0..19).
history(0..20).
