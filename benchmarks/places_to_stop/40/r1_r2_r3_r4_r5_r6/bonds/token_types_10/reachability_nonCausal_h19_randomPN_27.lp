% generation_policy: direct_relaxed_full
:- not holds(p4,a1,20).
:- not holds(p7,a2,20).
:- not holds(p7,a4,20).
:- not holds(p8,a0,20).
:- not holdsbonds(p8,a6,a7,20).
:- not holdsbonds(p9,a3,a8,20).
:- not holdsbonds(p9,a5,a9,20).
time(0..19).
history(0..20).
