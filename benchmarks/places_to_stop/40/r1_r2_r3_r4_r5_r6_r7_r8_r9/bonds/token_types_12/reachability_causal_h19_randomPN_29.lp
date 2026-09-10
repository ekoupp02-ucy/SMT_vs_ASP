% generation_policy: strict
:- not holds(p11,a3,20).
:- not holds(p12,a10,20).
:- not holds(p23,a11,20).
:- not holds(p33,a5,20).
:- not holdsbonds(p23,a2,a8,20).
:- not holdsbonds(p23,a4,a9,20).
:- not holdsbonds(p31,a1,a7,20).
:- not holdsbonds(p6,a0,a6,20).
time(0..19).
history(0..20).
