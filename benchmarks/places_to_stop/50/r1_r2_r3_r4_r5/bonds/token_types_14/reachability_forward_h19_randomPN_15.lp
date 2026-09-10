% generation_policy: strict
:- not holds(p4,a1,20).
:- not holds(p5,a4,20).
:- not holds(p7,a8,20).
:- not holds(p8,a0,20).
:- not holdsbonds(p14,a3,a7,20).
:- not holdsbonds(p16,a10,a11,20).
:- not holdsbonds(p24,a2,a6,20).
:- not holdsbonds(p30,a13,a9,20).
:- not holdsbonds(p33,a12,a5,20).
time(0..19).
history(0..20).
