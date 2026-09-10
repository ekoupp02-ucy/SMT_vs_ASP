%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p2,t0,a1).
ptarc(p2,t6,a7).
ptarc(p2,t7,a1).
ptarc(p3,t2,a1).
ptarcb(p4,t3,a2,a8).
ptarc(p5,t4,a0).
ptarcb(p5,t4,a2,a8).
ptarc(p6,t8,a2).
ptarc(p7,t5,a7).
ptarc(p9,t9,a0).
tparc(t0,p5,a1).
tparc(t1,p3,a1).
tparc(t2,p2,a1).
tparcb(t3,p1,a2,a8).
tparc(t4,p9,a0).
tparcb(t4,p9,a2,a8).
tparc(t5,p2,a7).
tparc(t6,p7,a7).
tparc(t7,p2,a1).
tparc(t8,p6,a2).
tparc(t9,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a7,0).
holds(p5,a0,0).
holdsbonds(p4,a2,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
