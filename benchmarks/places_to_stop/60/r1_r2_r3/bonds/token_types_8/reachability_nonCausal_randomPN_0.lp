% generation_policy: strict
:- not holds(p11,a1,11).
:- not holds(p12,a4,11).
:- not holds(p33,a2,11).
:- not holds(p42,a6,11).
:- not holds(p52,a5,11).
:- not holds(p8,a3,11).
:- not holdsbonds(p9,a0,a7,11).
time(0..10).
history(0..11).
