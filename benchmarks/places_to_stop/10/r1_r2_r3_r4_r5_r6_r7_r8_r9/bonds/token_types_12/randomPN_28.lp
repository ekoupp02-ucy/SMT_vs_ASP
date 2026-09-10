%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a8).
ptarc(p2,t0,a3).
ptarcb(p2,t0,a2,a4).
ptarc(p2,t10,a8).
ptarc(p3,t2,a8).
ptarc(p3,t3,a7).
ptarc(p4,t4,a5).
ptarc(p5,t6,a0).
ptarc(p6,t8,a2).
ptarc(p7,t7,a2).
ptarc(p8,t9,a5).
ptarc(p9,t5,a9).
tparc(t0,p6,a3).
tparcb(t0,p6,a2,a4).
tparc(t1,p3,a8).
tparc(t2,p2,a8).
tparc(t3,p2,a7).
tparc(t4,p8,a5).
tparc(t5,p1,a9).
tparc(t6,p1,a0).
tparc(t7,p4,a2).
tparc(t8,p7,a2).
tparc(t9,p5,a5).
tparc(t10,p9,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a3,0).
holds(p3,a7,0).
holds(p4,a5,0).
holds(p5,a0,0).
holds(p9,a9,0).
holdsbonds(p2,a2,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
