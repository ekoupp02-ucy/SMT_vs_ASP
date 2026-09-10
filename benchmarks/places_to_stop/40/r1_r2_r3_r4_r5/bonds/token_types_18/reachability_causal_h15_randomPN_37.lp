% generation_policy: relaxed_fallback
:- not holds(p12,a12,16).
:- not holds(p15,a4,16).
:- not holds(p25,a3,16).
:- not holds(p3,a15,16).
:- not holds(p3,a6,16).
:- not holds(p3,a7,16).
:- not holds(p4,a1,16).
:- not holds(p4,a11,16).
:- not holdsbonds(p12,a10,a13,16).
:- not holdsbonds(p15,a0,a5,16).
:- not holdsbonds(p3,a14,a16,16).
:- not holdsbonds(p3,a17,a2,16).
:- not holdsbonds(p6,a8,a9,16).
time(0..15).
history(0..16).
