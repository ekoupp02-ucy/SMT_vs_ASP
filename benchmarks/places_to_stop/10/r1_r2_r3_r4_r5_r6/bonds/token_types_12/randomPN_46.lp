%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a11).
ptarc(p2,t1,a10).
ptarc(p2,t1,a3).
ptarcb(p2,t1,a5,a7).
ptarc(p2,t6,a2).
ptarc(p3,t0,a8).
ptarc(p4,t8,a0).
ptarc(p5,t5,a8).
ptarc(p6,t4,a8).
ptarc(p7,t3,a2).
ptarc(p8,t7,a0).
ptarc(p9,t9,a7).
tparc(t0,p6,a8).
tparc(t1,p1,a3).
tparc(t1,p1,a10).
tparcb(t1,p1,a5,a7).
tparc(t2,p3,a11).
tparc(t3,p2,a2).
tparc(t4,p5,a8).
tparc(t5,p7,a8).
tparc(t6,p2,a2).
tparc(t7,p4,a0).
tparc(t8,p4,a0).
tparc(t9,p8,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a10,0).
holds(p2,a2,0).
holds(p2,a3,0).
holds(p3,a8,0).
holds(p4,a0,0).
holdsbonds(p2,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
