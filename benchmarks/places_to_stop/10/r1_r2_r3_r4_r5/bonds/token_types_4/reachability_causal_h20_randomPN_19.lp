% generation_policy: relaxed_fallback
:- not holds(p5,a3,21).
:- not holds(p6,a2,21).
:- not holdsbonds(p6,a0,a1,21).
time(0..20).
history(0..21).
