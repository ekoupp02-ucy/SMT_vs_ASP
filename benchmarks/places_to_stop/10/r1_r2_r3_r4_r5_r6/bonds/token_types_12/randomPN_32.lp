%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a4).
ptarc(p0,t7,a10).
ptarc(p2,t5,a2).
ptarcb(p2,t5,a0,a4).
ptarc(p3,t1,a1).
ptarc(p4,t4,a3).
ptarc(p5,t3,a4).
ptarc(p6,t6,a4).
ptarc(p7,t2,a3).
ptarc(p7,t9,a10).
ptarc(p8,t8,a4).
ptarc(p9,t10,a4).
tparc(t0,p6,a4).
tparc(t1,p1,a1).
tparc(t2,p4,a3).
tparc(t3,p9,a4).
tparc(t4,p6,a3).
tparc(t5,p5,a2).
tparcb(t5,p5,a0,a4).
tparc(t6,p8,a4).
tparc(t7,p7,a10).
tparc(t8,p2,a4).
tparc(t9,p7,a10).
tparc(t10,p3,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a2,0).
holds(p3,a1,0).
holds(p4,a3,0).
holdsbonds(p2,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
