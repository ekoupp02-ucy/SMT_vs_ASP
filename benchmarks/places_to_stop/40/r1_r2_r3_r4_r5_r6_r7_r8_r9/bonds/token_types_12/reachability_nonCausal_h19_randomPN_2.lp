% generation_policy: direct_relaxed_full
:- not holds(p0,a1,20).
:- not holds(p0,a3,20).
:- not holds(p0,a5,20).
:- not holds(p5,a2,20).
:- not holdsbonds(p0,a11,a8,20).
:- not holdsbonds(p11,a10,a9,20).
:- not holdsbonds(p32,a4,a6,20).
:- not holdsbonds(p8,a0,a7,20).
time(0..19).
history(0..20).
