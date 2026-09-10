% generation_policy: direct_relaxed_full
:- not holds(p11,a1,20).
:- not holds(p2,a2,20).
:- not holds(p2,a4,20).
:- not holds(p3,a8,20).
:- not holdsbonds(p16,a10,a7,20).
:- not holdsbonds(p20,a6,a9,20).
:- not holdsbonds(p36,a11,a5,20).
:- not holdsbonds(p4,a0,a3,20).
time(0..19).
history(0..20).
