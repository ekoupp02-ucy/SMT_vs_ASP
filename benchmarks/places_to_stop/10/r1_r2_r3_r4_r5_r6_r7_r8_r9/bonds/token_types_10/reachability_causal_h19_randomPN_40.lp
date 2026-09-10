% generation_policy: relaxed_fallback
:- not holds(p0,a0,20).
:- not holds(p0,a1,20).
:- not holds(p0,a5,20).
:- not holds(p0,a6,20).
:- not holds(p0,a9,20).
:- not holds(p2,a4,20).
:- not holdsbonds(p0,a2,a7,20).
:- not holdsbonds(p0,a3,a8,20).
time(0..19).
history(0..20).
