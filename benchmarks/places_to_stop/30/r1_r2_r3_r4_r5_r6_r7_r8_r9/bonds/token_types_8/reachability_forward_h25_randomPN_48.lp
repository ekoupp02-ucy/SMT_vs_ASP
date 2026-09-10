% generation_policy: strict
:- not holds(p2,a3,26).
:- not holds(p3,a4,26).
:- not holdsbonds(p0,a1,a2,26).
:- not holdsbonds(p0,a1,a6,26).
:- not holdsbonds(p3,a0,a5,26).
:- not holdsbonds(p3,a5,a7,26).
time(0..25).
history(0..26).
