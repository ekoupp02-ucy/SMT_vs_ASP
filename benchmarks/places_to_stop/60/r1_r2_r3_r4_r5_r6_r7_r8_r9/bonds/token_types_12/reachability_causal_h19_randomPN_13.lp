% generation_policy: direct_relaxed_full
:- not holds(p12,a1,20).
:- not holds(p16,a3,20).
:- not holdsbonds(p12,a10,a5,20).
:- not holdsbonds(p2,a8,a9,20).
:- not holdsbonds(p24,a11,a7,20).
:- not holdsbonds(p28,a0,a2,20).
:- not holdsbonds(p6,a4,a6,20).
time(0..19).
history(0..20).
