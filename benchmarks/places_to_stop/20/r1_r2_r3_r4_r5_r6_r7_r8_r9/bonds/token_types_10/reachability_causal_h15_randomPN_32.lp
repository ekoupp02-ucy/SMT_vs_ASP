% generation_policy: relaxed_fallback
:- not holds(p12,a5,16).
:- not holds(p2,a4,16).
:- not holds(p5,a3,16).
:- not holdsbonds(p13,a6,a8,16).
:- not holdsbonds(p13,a6,a9,16).
:- not holdsbonds(p2,a0,a1,16).
:- not holdsbonds(p6,a2,a7,16).
time(0..15).
history(0..16).
