% generation_policy: direct_relaxed_full
:- not holds(p5,a1,20).
:- not holdsbonds(p15,a3,a6,20).
:- not holdsbonds(p15,a6,a7,20).
:- not holdsbonds(p17,a0,a2,20).
:- not holdsbonds(p25,a5,a8,20).
:- not holdsbonds(p29,a4,a9,20).
time(0..19).
history(0..20).
