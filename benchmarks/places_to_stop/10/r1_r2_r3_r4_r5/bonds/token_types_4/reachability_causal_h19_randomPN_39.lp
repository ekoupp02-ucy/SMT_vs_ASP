% generation_policy: relaxed_fallback
:- not holds(p5,a1,20).
:- not holds(p6,a3,20).
:- not holdsbonds(p8,a0,a2,20).
time(0..19).
history(0..20).
