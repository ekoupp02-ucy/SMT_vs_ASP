% generation_policy: relaxed_fallback
:- not holds(p10,a0,16).
:- not holds(p16,a4,16).
:- not holdsbonds(p12,a6,a7,16).
:- not holdsbonds(p14,a1,a3,16).
:- not holdsbonds(p8,a2,a5,16).
time(0..15).
history(0..16).
