% generation_policy: relaxed_fallback
:- not holds(p4,a1,16).
:- not holds(p4,a3,16).
:- not holdsbonds(p4,a0,a2,16).
time(0..15).
history(0..16).
