% generation_policy: direct_relaxed_full
:- not holds(p20,a1,20).
:- not holds(p42,a0,20).
:- not holds(p5,a2,20).
:- not holds(p52,a5,20).
:- not holdsbonds(p36,a3,a4,20).
:- not holdsbonds(p37,a6,a7,20).
time(0..19).
history(0..20).
