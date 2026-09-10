%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t7,a4,a9).
ptarc(p2,t0,a4).
ptarc(p2,t0,a2).
ptarc(p2,t0,a7).
ptarc(p2,t2,a7).
ptarcb(p3,t6,a12,a3).
ptarc(p4,t3,a4).
ptarc(p5,t4,a7).
ptarc(p6,t5,a8).
ptarc(p7,t1,a8).
ptarc(p7,t1,a4).
ptarc(p7,t1,a2).
ptarc(p9,t8,a7).
tparcb(t0,p8,a2,a4).
tparc(t0,p9,a7).
tparcb(t1,p2,a2,a4).
tparc(t1,p6,a8).
tparc(t2,p5,a7).
tparc(t3,p3,a4).
tparc(t4,p2,a7).
tparc(t5,p4,a8).
tparcb(t6,p7,a12,a3).
tparcb(t7,p3,a4,a9).
tparc(t8,p1,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a2,0).
holds(p2,a7,0).
holds(p6,a8,0).
holdsbonds(p0,a4,a9,0).
holdsbonds(p3,a12,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
