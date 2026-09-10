% generation_policy: relaxed_fallback
:- not holds(p4,a1,21).
:- not holds(p4,a6,21).
:- not holds(p4,a7,21).
:- not holds(p5,a0,21).
:- not holds(p7,a4,21).
:- not holds(p7,a5,21).
:- not holdsbonds(p7,a2,a3,21).
time(0..20).
history(0..21).
