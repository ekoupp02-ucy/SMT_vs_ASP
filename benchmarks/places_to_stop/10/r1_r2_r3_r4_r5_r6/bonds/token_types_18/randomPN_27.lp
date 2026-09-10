%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p5,t4,a15).
ptarc(p6,t3,a15).
ptarcb(p7,t1,a1,a9).
ptarc(p8,t0,a17).
ptarc(p8,t0,a9).
ptarc(p8,t0,a3).
ptarc(p8,t0,a1).
ptarc(p8,t0,a0).
ptarc(p9,t2,a15).
tparc(t0,p2,a0).
tparc(t0,p3,a3).
tparcb(t0,p7,a1,a17).
tparc(t0,p4,a9).
tparcb(t1,p1,a1,a9).
tparc(t2,p6,a15).
tparc(t3,p5,a15).
tparc(t4,p8,a15).
tparc(t5,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a16,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p5,a15,0).
holds(p8,a0,0).
holds(p8,a17,0).
holds(p8,a3,0).
holdsbonds(p7,a1,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
