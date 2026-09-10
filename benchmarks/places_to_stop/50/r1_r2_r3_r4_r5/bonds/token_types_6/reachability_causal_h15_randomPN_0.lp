% generation_policy: relaxed_fallback
:- not holds(p4,a1,16).
:- not holds(p5,a3,16).
:- not holds(p7,a4,16).
:- not holdsbonds(p5,a0,a2,16).
:- not holdsbonds(p5,a0,a5,16).
:- not holdsbonds(p5,a2,a5,16).
time(0..15).
history(0..16).
