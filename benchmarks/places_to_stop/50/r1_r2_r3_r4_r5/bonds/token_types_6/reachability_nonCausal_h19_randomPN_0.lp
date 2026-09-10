% generation_policy: direct_relaxed_full
:- not holds(p4,a1,20).
:- not holds(p5,a3,20).
:- not holds(p7,a4,20).
:- not holdsbonds(p5,a0,a2,20).
:- not holdsbonds(p5,a0,a5,20).
:- not holdsbonds(p5,a2,a5,20).
time(0..19).
history(0..20).
