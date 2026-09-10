% generation_policy: strict
:- not holds(p12,a1,11).
:- not holds(p12,a2,11).
:- not holdsbonds(p23,a7,a8,11).
:- not holdsbonds(p26,a0,a4,11).
:- not holdsbonds(p52,a5,a9,11).
:- not holdsbonds(p59,a3,a6,11).
time(0..10).
history(0..11).
