% generation_policy: relaxed_fallback
:- not holds(p0,a1,20).
:- not holds(p2,a0,20).
:- not holdsbonds(p0,a2,a3,20).
:- not holdsbonds(p7,a4,a5,20).
time(0..19).
history(0..20).
