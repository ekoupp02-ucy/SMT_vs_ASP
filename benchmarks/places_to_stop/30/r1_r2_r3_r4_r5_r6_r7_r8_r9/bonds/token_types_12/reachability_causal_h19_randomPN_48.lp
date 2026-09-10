% generation_policy: strict
:- not holds(p0,a1,20).
:- not holds(p2,a4,20).
:- not holds(p2,a8,20).
:- not holdsbonds(p12,a10,a7,20).
:- not holdsbonds(p13,a11,a3,20).
:- not holdsbonds(p13,a11,a9,20).
:- not holdsbonds(p16,a5,a6,20).
:- not holdsbonds(p18,a0,a2,20).
time(0..19).
history(0..20).
