% generation_policy: strict
:- not holds(p0,a0,20).
:- not holds(p0,a1,20).
:- not holds(p0,a5,20).
:- not holds(p1,a3,20).
:- not holds(p1,a7,20).
:- not holdsbonds(p5,a2,a6,20).
:- not holdsbonds(p5,a2,a8,20).
:- not holdsbonds(p5,a4,a9,20).
time(0..19).
history(0..20).
