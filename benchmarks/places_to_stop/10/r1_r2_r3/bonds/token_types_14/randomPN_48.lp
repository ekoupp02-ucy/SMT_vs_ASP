%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p2,t0,a2).
ptarc(p3,t2,a3).
ptarc(p4,t3,a3).
ptarc(p5,t1,a3).
ptarc(p6,t4,a1).
ptarcb(p6,t4,a13,a7).
ptarc(p7,t6,a1).
ptarc(p8,t7,a6).
ptarc(p9,t8,a2).
tparc(t0,p9,a2).
tparc(t1,p3,a3).
tparc(t2,p4,a3).
tparc(t3,p2,a3).
tparc(t4,p7,a1).
tparcb(t4,p7,a13,a7).
tparc(t5,p6,a1).
tparc(t6,p5,a1).
tparc(t7,p1,a6).
tparc(t8,p8,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a2,0).
holds(p3,a3,0).
holds(p8,a6,0).
holdsbonds(p6,a13,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
