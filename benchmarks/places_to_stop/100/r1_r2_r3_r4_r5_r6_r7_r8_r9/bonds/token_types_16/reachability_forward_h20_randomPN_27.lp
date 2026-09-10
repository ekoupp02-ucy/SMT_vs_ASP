% generation_policy: strict
:- not holds(p11,a1,21).
:- not holds(p11,a11,21).
:- not holds(p19,a12,21).
:- not holds(p5,a2,21).
:- not holdsbonds(p11,a10,a5,21).
:- not holdsbonds(p23,a3,a4,21).
:- not holdsbonds(p28,a13,a6,21).
:- not holdsbonds(p30,a14,a15,21).
:- not holdsbonds(p42,a7,a9,21).
:- not holdsbonds(p79,a0,a8,21).
time(0..20).
history(0..21).
