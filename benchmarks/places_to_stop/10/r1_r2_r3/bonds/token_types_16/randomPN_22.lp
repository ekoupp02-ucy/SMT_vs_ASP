%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a6).
ptarc(p2,t0,a3).
ptarc(p3,t3,a3).
ptarc(p4,t2,a0).
ptarc(p5,t5,a6).
ptarc(p6,t1,a10).
ptarc(p7,t6,a10).
ptarc(p8,t7,a2).
ptarcb(p8,t7,a10,a9).
ptarc(p9,t8,a10).
tparc(t0,p3,a3).
tparc(t1,p8,a10).
tparc(t2,p1,a0).
tparc(t3,p4,a3).
tparc(t4,p5,a6).
tparc(t5,p6,a6).
tparc(t6,p9,a10).
tparc(t7,p7,a2).
tparcb(t7,p7,a10,a9).
tparc(t8,p2,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a3,0).
holds(p4,a0,0).
holds(p8,a2,0).
holdsbonds(p8,a10,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
