% generation_policy: strict
:- not holds(p0,a1,20).
:- not holds(p0,a10,20).
:- not holds(p10,a0,20).
:- not holds(p17,a2,20).
:- not holds(p18,a7,20).
:- not holds(p2,a4,20).
:- not holds(p2,a9,20).
:- not holds(p6,a11,20).
:- not holdsbonds(p4,a5,a8,20).
:- not holdsbonds(p8,a3,a6,20).
time(0..19).
history(0..20).
