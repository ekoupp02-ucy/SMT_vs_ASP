%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a13).
ptarc(p2,t2,a9).
ptarc(p3,t1,a1).
ptarc(p4,t7,a3).
ptarc(p5,t4,a9).
ptarcb(p5,t4,a3,a4).
ptarc(p6,t3,a3).
ptarc(p7,t6,a4).
ptarc(p8,t0,a4).
ptarc(p9,t8,a4).
tparc(t0,p5,a4).
tparc(t1,p1,a1).
tparc(t2,p3,a9).
tparc(t3,p4,a3).
tparc(t4,p7,a9).
tparcb(t4,p7,a3,a4).
tparc(t5,p6,a13).
tparc(t6,p9,a4).
tparc(t7,p8,a3).
tparc(t8,p2,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a9,0).
holds(p3,a1,0).
holdsbonds(p5,a3,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
