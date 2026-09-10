%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a4).
ptarc(p2,t5,a10).
ptarc(p3,t0,a10).
ptarc(p4,t7,a8).
ptarc(p5,t6,a10).
ptarc(p6,t1,a6).
ptarc(p7,t4,a10).
ptarc(p8,t3,a2).
ptarcb(p8,t3,a0,a6).
ptarc(p9,t8,a4).
tparc(t0,p5,a10).
tparc(t1,p1,a6).
tparc(t2,p9,a4).
tparc(t3,p3,a2).
tparcb(t3,p3,a0,a6).
tparc(t4,p2,a10).
tparc(t5,p6,a10).
tparc(t6,p7,a10).
tparc(t7,p8,a8).
tparc(t8,p4,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a10,0).
holds(p4,a8,0).
holds(p8,a2,0).
holdsbonds(p8,a0,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
