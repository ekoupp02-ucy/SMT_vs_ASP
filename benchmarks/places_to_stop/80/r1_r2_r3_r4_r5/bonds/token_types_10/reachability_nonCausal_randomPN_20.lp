% generation_policy: relaxed_fallback
:- not holds(p0,a1,11).
:- not holds(p0,a4,11).
:- not holds(p16,a6,11).
:- not holdsbonds(p16,a2,a3,11).
:- not holdsbonds(p16,a3,a5,11).
:- not holdsbonds(p31,a7,a8,11).
:- not holdsbonds(p49,a0,a9,11).
time(0..10).
history(0..11).
