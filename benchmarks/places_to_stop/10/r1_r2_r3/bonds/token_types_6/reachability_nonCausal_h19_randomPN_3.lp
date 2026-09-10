% generation_policy: strict
:- not holds(p1,a1,20).
:- not holds(p4,a4,20).
:- not holds(p6,a5,20).
:- not holds(p9,a0,20).
:- not holdsbonds(p9,a2,a3,20).
time(0..19).
history(0..20).
