% generation_policy: relaxed_fallback
:- not holds(p0,a0,20).
:- not holds(p0,a3,20).
:- not holdsbonds(p2,a1,a2,20).
time(0..19).
history(0..20).
