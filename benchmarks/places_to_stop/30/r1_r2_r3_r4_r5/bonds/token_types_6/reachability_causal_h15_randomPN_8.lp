% generation_policy: relaxed_fallback
:- not holds(p3,a1,16).
:- not holds(p5,a0,16).
:- not holdsbonds(p11,a2,a4,16).
:- not holdsbonds(p15,a3,a5,16).
time(0..15).
history(0..16).
