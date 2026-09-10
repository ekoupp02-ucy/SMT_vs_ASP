% generation_policy: strict
:- not holds(p53,a1,26).
:- not holdsbonds(p25,a2,a3,26).
:- not holdsbonds(p25,a3,a4,26).
:- not holdsbonds(p50,a0,a5,26).
time(0..25).
history(0..26).
