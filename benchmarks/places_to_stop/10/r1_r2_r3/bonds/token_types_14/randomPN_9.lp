%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a9).
ptarc(p2,t6,a12).
ptarcb(p2,t6,a13,a2).
ptarc(p3,t3,a3).
ptarc(p4,t2,a10).
ptarc(p5,t4,a1).
ptarc(p6,t5,a9).
ptarc(p7,t0,a1).
ptarc(p8,t8,a9).
ptarc(p9,t7,a3).
tparc(t0,p5,a1).
tparc(t1,p6,a9).
tparc(t2,p1,a10).
tparc(t3,p4,a3).
tparc(t4,p3,a1).
tparc(t5,p8,a9).
tparc(t6,p7,a12).
tparcb(t6,p7,a13,a2).
tparc(t7,p2,a3).
tparc(t8,p9,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a11,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a12,0).
holds(p3,a3,0).
holds(p4,a10,0).
holds(p5,a1,0).
holdsbonds(p2,a13,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
