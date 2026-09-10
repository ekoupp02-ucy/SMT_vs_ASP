% generation_policy: relaxed_fallback
:- not holds(p4,a0,20).
:- not holds(p4,a1,20).
:- not holdsbonds(p10,a3,a4,20).
:- not holdsbonds(p19,a2,a5,20).
time(0..19).
history(0..20).
