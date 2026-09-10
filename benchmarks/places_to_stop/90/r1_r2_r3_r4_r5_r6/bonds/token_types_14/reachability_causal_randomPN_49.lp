% generation_policy: relaxed_fallback
:- not holds(p11,a5,11).
:- not holds(p5,a11,11).
:- not holds(p5,a7,11).
:- not holds(p63,a10,11).
:- not holdsbonds(p10,a12,a13,11).
:- not holdsbonds(p16,a1,a4,11).
:- not holdsbonds(p66,a0,a9,11).
:- not holdsbonds(p7,a3,a6,11).
:- not holdsbonds(p8,a2,a8,11).
time(0..10).
history(0..11).
