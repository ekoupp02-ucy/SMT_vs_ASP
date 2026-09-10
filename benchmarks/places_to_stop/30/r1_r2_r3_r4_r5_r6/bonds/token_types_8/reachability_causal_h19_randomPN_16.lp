% generation_policy: direct_relaxed_full
:- not holds(p12,a4,20).
:- not holds(p22,a3,20).
:- not holdsbonds(p12,a1,a6,20).
:- not holdsbonds(p18,a2,a7,20).
:- not holdsbonds(p22,a0,a5,20).
time(0..19).
history(0..20).
