% generation_policy: relaxed_fallback
:- not holds(p4,a1,16).
:- not holds(p4,a5,16).
:- not holds(p4,a6,16).
:- not holds(p4,a7,16).
:- not holds(p5,a0,16).
:- not holds(p7,a4,16).
:- not holdsbonds(p7,a2,a3,16).
time(0..15).
history(0..16).
