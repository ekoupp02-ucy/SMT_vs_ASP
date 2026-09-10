%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p2,t2,a15).
ptarc(p3,t3,a1).
ptarc(p4,t0,a7).
ptarcb(p4,t0,a2,a6).
ptarc(p5,t8,a2).
ptarc(p6,t5,a3).
ptarc(p7,t6,a15).
ptarc(p8,t7,a2).
ptarc(p9,t4,a7).
tparc(t0,p8,a7).
tparcb(t0,p8,a2,a6).
tparc(t1,p6,a3).
tparc(t2,p7,a15).
tparc(t3,p4,a1).
tparc(t4,p1,a7).
tparc(t5,p2,a3).
tparc(t6,p3,a15).
tparc(t7,p5,a2).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a15,0).
holds(p3,a1,0).
holds(p4,a7,0).
holdsbonds(p4,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
