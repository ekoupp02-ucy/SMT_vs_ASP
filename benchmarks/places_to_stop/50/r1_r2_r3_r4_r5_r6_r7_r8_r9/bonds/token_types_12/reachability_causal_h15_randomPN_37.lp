% generation_policy: relaxed_fallback
:- not holds(p0,a0,16).
:- not holds(p15,a11,16).
:- not holds(p20,a5,16).
:- not holds(p5,a6,16).
:- not holdsbonds(p0,a8,a9,16).
:- not holdsbonds(p10,a1,a7,16).
:- not holdsbonds(p17,a10,a3,16).
:- not holdsbonds(p30,a2,a4,16).
time(0..15).
history(0..16).
