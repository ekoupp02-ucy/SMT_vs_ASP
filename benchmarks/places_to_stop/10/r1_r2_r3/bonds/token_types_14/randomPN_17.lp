%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p2,t8,a3).
ptarc(p3,t4,a6).
ptarc(p4,t3,a8).
ptarcb(p4,t3,a4,a7).
ptarc(p5,t2,a10).
ptarc(p6,t5,a4).
ptarc(p7,t6,a6).
ptarc(p8,t7,a4).
ptarc(p9,t0,a4).
tparc(t0,p4,a4).
tparc(t1,p2,a3).
tparc(t2,p1,a10).
tparc(t3,p6,a8).
tparcb(t3,p6,a4,a7).
tparc(t4,p7,a6).
tparc(t5,p8,a4).
tparc(t6,p5,a6).
tparc(t7,p3,a4).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a9,0).
holds(p3,a6,0).
holds(p4,a8,0).
holds(p5,a10,0).
holdsbonds(p4,a4,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
