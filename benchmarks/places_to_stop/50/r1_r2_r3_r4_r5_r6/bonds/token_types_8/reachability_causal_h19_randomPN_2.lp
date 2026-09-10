% generation_policy: relaxed_fallback
:- not holds(p5,a5,20).
:- not holds(p8,a0,20).
:- not holdsbonds(p17,a2,a6,20).
:- not holdsbonds(p21,a1,a3,20).
:- not holdsbonds(p33,a4,a7,20).
time(0..19).
history(0..20).
