% generation_policy: relaxed_fallback
:- not holds(p0,a1,16).
:- not holds(p0,a4,16).
:- not holds(p5,a9,16).
:- not holds(p7,a7,16).
:- not holdsbonds(p0,a10,a5,16).
:- not holdsbonds(p10,a3,a8,16).
:- not holdsbonds(p12,a2,a6,16).
:- not holdsbonds(p6,a0,a11,16).
time(0..15).
history(0..16).
