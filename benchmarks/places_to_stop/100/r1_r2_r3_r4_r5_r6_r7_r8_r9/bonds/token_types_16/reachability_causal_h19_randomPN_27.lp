% generation_policy: direct_relaxed_full
:- not holds(p11,a1,20).
:- not holds(p11,a11,20).
:- not holds(p19,a12,20).
:- not holds(p5,a2,20).
:- not holdsbonds(p11,a10,a5,20).
:- not holdsbonds(p23,a3,a4,20).
:- not holdsbonds(p24,a14,a15,20).
:- not holdsbonds(p28,a13,a6,20).
:- not holdsbonds(p42,a7,a9,20).
:- not holdsbonds(p79,a0,a8,20).
time(0..19).
history(0..20).
