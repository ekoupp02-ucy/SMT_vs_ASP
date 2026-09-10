% generation_policy: relaxed_fallback
:- not holds(p4,a8,16).
:- not holds(p8,a5,16).
:- not holdsbonds(p21,a4,a6,16).
:- not holdsbonds(p32,a1,a2,16).
:- not holdsbonds(p93,a3,a9,16).
:- not holdsbonds(p94,a0,a7,16).
time(0..15).
history(0..16).
