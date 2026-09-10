% generation_policy: relaxed_fallback
:- not holds(p12,a12,11).
:- not holds(p15,a4,11).
:- not holds(p3,a15,11).
:- not holds(p3,a6,11).
:- not holds(p3,a7,11).
:- not holds(p4,a1,11).
:- not holds(p4,a11,11).
:- not holds(p9,a3,11).
:- not holdsbonds(p12,a10,a13,11).
:- not holdsbonds(p15,a0,a5,11).
:- not holdsbonds(p3,a14,a16,11).
:- not holdsbonds(p3,a17,a2,11).
:- not holdsbonds(p6,a8,a9,11).
time(0..10).
history(0..11).
