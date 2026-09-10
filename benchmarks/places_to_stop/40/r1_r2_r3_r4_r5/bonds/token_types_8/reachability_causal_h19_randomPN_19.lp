% generation_policy: relaxed_fallback
:- not holds(p3,a1,20).
:- not holds(p4,a7,20).
:- not holdsbonds(p13,a2,a3,20).
:- not holdsbonds(p17,a4,a6,20).
:- not holdsbonds(p25,a0,a5,20).
time(0..19).
history(0..20).
