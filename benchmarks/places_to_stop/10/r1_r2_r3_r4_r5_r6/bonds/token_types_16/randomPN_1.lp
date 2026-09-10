%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a10).
ptarc(p2,t8,a3).
ptarc(p3,t5,a8).
ptarc(p4,t3,a10).
ptarc(p5,t4,a3).
ptarc(p6,t0,a13).
ptarcb(p6,t0,a2,a7).
ptarc(p7,t6,a10).
ptarc(p8,t7,a3).
ptarc(p9,t2,a8).
tparc(t0,p1,a13).
tparcb(t0,p1,a2,a7).
tparc(t1,p4,a10).
tparc(t2,p3,a8).
tparc(t3,p7,a10).
tparc(t4,p8,a3).
tparc(t5,p6,a8).
tparc(t6,p5,a10).
tparc(t7,p2,a3).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a3,0).
holds(p3,a8,0).
holds(p6,a13,0).
holdsbonds(p6,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
