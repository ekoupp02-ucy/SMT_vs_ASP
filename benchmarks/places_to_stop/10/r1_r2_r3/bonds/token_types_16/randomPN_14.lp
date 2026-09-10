%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a3).
ptarc(p2,t0,a2).
ptarc(p3,t2,a13).
ptarc(p4,t3,a9).
ptarc(p5,t6,a4).
ptarc(p6,t5,a2).
ptarcb(p6,t5,a10,a15).
ptarc(p7,t1,a9).
ptarc(p8,t7,a4).
ptarc(p9,t4,a4).
tparc(t0,p6,a2).
tparc(t1,p4,a9).
tparc(t2,p1,a13).
tparc(t3,p2,a9).
tparc(t4,p5,a4).
tparc(t5,p3,a2).
tparcb(t5,p3,a10,a15).
tparc(t6,p8,a4).
tparc(t7,p7,a4).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a14,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a2,0).
holds(p3,a13,0).
holds(p4,a9,0).
holds(p5,a4,0).
holdsbonds(p6,a10,a15,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
