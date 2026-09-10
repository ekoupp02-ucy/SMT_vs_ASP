% generation_policy: strict
:- not holds(p0,a0,20).
:- not holds(p0,a5,20).
:- not holds(p5,a11,20).
:- not holds(p9,a6,20).
:- not holdsbonds(p11,a4,a8,20).
:- not holdsbonds(p18,a3,a7,20).
:- not holdsbonds(p5,a2,a9,20).
:- not holdsbonds(p9,a1,a10,20).
time(0..19).
history(0..20).
