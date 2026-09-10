% generation_policy: strict
:- not holds(p11,a1,11).
:- not holds(p11,a11,11).
:- not holds(p19,a12,11).
:- not holds(p5,a2,11).
:- not holdsbonds(p11,a10,a5,11).
:- not holdsbonds(p23,a3,a4,11).
:- not holdsbonds(p28,a13,a6,11).
:- not holdsbonds(p30,a14,a15,11).
:- not holdsbonds(p42,a7,a9,11).
:- not holdsbonds(p79,a0,a8,11).
time(0..10).
history(0..11).
