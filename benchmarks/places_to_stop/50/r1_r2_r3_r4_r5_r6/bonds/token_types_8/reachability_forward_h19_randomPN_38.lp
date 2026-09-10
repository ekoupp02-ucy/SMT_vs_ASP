% generation_policy: strict
:- not holds(p3,a2,20).
:- not holdsbonds(p2,a4,a6,20).
:- not holdsbonds(p2,a4,a7,20).
:- not holdsbonds(p2,a6,a7,20).
:- not holdsbonds(p42,a0,a1,20).
:- not holdsbonds(p48,a3,a5,20).
time(0..19).
history(0..20).
