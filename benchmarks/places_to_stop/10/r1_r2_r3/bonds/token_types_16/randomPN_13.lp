%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a13).
ptarc(p2,t3,a10).
ptarc(p3,t2,a3).
ptarc(p4,t1,a4).
ptarcb(p4,t1,a13,a7).
ptarc(p5,t4,a10).
ptarc(p6,t0,a3).
ptarc(p7,t6,a8).
ptarc(p8,t7,a13).
ptarc(p9,t8,a3).
tparc(t0,p3,a3).
tparc(t1,p1,a4).
tparcb(t1,p1,a13,a7).
tparc(t2,p9,a3).
tparc(t3,p5,a10).
tparc(t4,p4,a10).
tparc(t5,p8,a13).
tparc(t6,p6,a8).
tparc(t7,p7,a13).
tparc(t8,p2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a10,0).
holds(p3,a3,0).
holds(p4,a4,0).
holds(p7,a8,0).
holdsbonds(p4,a13,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
