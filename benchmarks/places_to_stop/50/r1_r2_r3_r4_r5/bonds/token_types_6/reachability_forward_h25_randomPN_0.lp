% generation_policy: strict
:- not holds(p4,a1,26).
:- not holds(p5,a3,26).
:- not holds(p6,a4,26).
:- not holdsbonds(p5,a0,a2,26).
:- not holdsbonds(p5,a0,a5,26).
:- not holdsbonds(p5,a2,a5,26).
time(0..25).
history(0..26).
