% generation_policy: strict
:- not holds(p11,a3,26).
:- not holds(p12,a10,26).
:- not holds(p23,a11,26).
:- not holds(p33,a5,26).
:- not holdsbonds(p23,a2,a8,26).
:- not holdsbonds(p23,a4,a9,26).
:- not holdsbonds(p3,a1,a7,26).
:- not holdsbonds(p6,a0,a6,26).
time(0..25).
history(0..26).
