% generation_policy: relaxed_fallback
:- not holds(p1,a4,16).
:- not holds(p2,a0,16).
:- not holds(p3,a3,16).
:- not holds(p3,a7,16).
:- not holdsbonds(p5,a2,a6,16).
:- not holdsbonds(p7,a1,a5,16).
time(0..15).
history(0..16).
