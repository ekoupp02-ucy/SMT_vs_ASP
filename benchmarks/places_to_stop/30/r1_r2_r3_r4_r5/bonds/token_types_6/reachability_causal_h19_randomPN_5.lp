% generation_policy: relaxed_fallback
:- not holds(p0,a0,20).
:- not holds(p0,a1,20).
:- not holds(p0,a5,20).
:- not holds(p10,a4,20).
:- not holdsbonds(p6,a2,a3,20).
time(0..19).
history(0..20).
