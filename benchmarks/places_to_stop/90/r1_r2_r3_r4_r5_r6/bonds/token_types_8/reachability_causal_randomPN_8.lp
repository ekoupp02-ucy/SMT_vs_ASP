% generation_policy: strict
:- not holds(p11,a1,11).
:- not holds(p33,a4,11).
:- not holds(p41,a3,11).
:- not holds(p66,a2,11).
:- not holdsbonds(p25,a0,a6,11).
:- not holdsbonds(p62,a5,a7,11).
time(0..10).
history(0..11).
