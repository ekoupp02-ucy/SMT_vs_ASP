% generation_policy: direct_relaxed_full
:- not holds(p10,a4,20).
:- not holds(p2,a0,20).
:- not holds(p2,a5,20).
:- not holdsbonds(p3,a1,a2,20).
:- not holdsbonds(p3,a1,a3,20).
time(0..19).
history(0..20).
