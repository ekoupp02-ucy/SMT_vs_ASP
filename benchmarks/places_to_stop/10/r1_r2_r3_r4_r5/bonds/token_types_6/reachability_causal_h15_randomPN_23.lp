% generation_policy: relaxed_fallback
:- not holds(p2,a1,16).
:- not holds(p2,a4,16).
:- not holds(p4,a0,16).
:- not holds(p9,a2,16).
:- not holdsbonds(p3,a3,a5,16).
time(0..15).
history(0..16).
