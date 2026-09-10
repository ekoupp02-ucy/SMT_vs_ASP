% generation_policy: strict
:- not holds(p12,a4,11).
:- not holds(p22,a3,11).
:- not holdsbonds(p12,a1,a6,11).
:- not holdsbonds(p18,a2,a7,11).
:- not holdsbonds(p22,a0,a5,11).
time(0..10).
history(0..11).
