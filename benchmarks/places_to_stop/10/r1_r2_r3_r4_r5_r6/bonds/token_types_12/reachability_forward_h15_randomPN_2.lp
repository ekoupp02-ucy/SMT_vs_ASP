% generation_policy: strict
:- not holds(p0,a0,16).
:- not holds(p0,a10,16).
:- not holds(p0,a2,16).
:- not holds(p8,a1,16).
:- not holdsbonds(p1,a4,a8,16).
:- not holdsbonds(p3,a6,a7,16).
:- not holdsbonds(p5,a11,a9,16).
:- not holdsbonds(p7,a3,a5,16).
time(0..15).
history(0..16).
