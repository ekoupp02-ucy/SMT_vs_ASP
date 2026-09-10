% generation_policy: strict
:- not holds(p4,a1,14).
:- not holds(p5,a3,14).
:- not holds(p6,a4,14).
:- not holdsbonds(p5,a0,a2,14).
:- not holdsbonds(p5,a0,a5,14).
:- not holdsbonds(p5,a2,a5,14).
time(0..13).
history(0..14).
