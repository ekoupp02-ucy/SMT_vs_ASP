% generation_policy: strict
:- not holds(p5,a3,20).
:- not holds(p7,a4,20).
:- not holdsbonds(p20,a1,a7,20).
:- not holdsbonds(p45,a0,a6,20).
:- not holdsbonds(p85,a2,a5,20).
time(0..19).
history(0..20).
