% generation_policy: relaxed_fallback
:- not holds(p10,a12,11).
:- not holds(p2,a14,11).
:- not holds(p2,a5,11).
:- not holds(p5,a10,11).
:- not holds(p5,a3,11).
:- not holdsbonds(p10,a0,a1,11).
:- not holdsbonds(p19,a7,a8,11).
:- not holdsbonds(p19,a7,a9,11).
:- not holdsbonds(p23,a11,a4,11).
:- not holdsbonds(p29,a13,a15,11).
:- not holdsbonds(p30,a2,a6,11).
time(0..10).
history(0..11).
