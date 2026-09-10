% generation_policy: strict
:- not holds(p0,a0,16).
:- not holds(p10,a10,16).
:- not holds(p2,a11,16).
:- not holds(p5,a7,16).
:- not holdsbonds(p0,a3,a4,16).
:- not holdsbonds(p10,a13,a5,16).
:- not holdsbonds(p10,a13,a8,16).
:- not holdsbonds(p13,a2,a9,16).
:- not holdsbonds(p9,a1,a6,16).
:- not holdsbonds(p9,a12,a6,16).
time(0..15).
history(0..16).
