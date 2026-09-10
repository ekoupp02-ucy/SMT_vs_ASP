%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a1).
ptarc(p2,t2,a2).
ptarcb(p2,t2,a12,a2).
ptarc(p3,t4,a2).
ptarc(p4,t5,a9).
ptarc(p5,t0,a9).
ptarc(p6,t3,a8).
ptarc(p7,t6,a9).
ptarc(p8,t1,a2).
ptarc(p9,t8,a9).
tparc(t0,p7,a9).
tparc(t1,p2,a2).
tparc(t2,p3,a2).
tparcb(t2,p3,a12,a2).
tparc(t3,p1,a8).
tparc(t4,p5,a2).
tparc(t5,p9,a9).
tparc(t6,p4,a9).
tparc(t7,p8,a1).
tparc(t8,p6,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p4,a9,0).
holds(p6,a8,0).
holdsbonds(p2,a12,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
