% generation_policy: strict
:- not holds(p0,a0,20).
:- not holds(p10,a2,20).
:- not holds(p2,a10,20).
:- not holds(p2,a8,20).
:- not holds(p6,a4,20).
:- not holdsbonds(p13,a5,a6,20).
:- not holdsbonds(p3,a11,a3,20).
:- not holdsbonds(p5,a1,a7,20).
:- not holdsbonds(p5,a1,a9,20).
time(0..19).
history(0..20).
