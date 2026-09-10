%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a4).
ptarc(p2,t2,a8).
ptarc(p3,t4,a8).
ptarc(p4,t3,a8).
ptarc(p5,t6,a8).
ptarc(p6,t8,a2).
ptarcb(p6,t8,a12,a4).
ptarc(p7,t0,a6).
ptarc(p8,t7,a3).
ptarc(p9,t1,a3).
tparc(t0,p1,a6).
tparc(t1,p8,a3).
tparc(t2,p4,a8).
tparc(t3,p3,a8).
tparc(t4,p5,a8).
tparc(t5,p6,a4).
tparc(t6,p7,a8).
tparc(t7,p2,a3).
tparc(t8,p9,a2).
tparcb(t8,p9,a12,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a8,0).
holds(p6,a2,0).
holds(p7,a6,0).
holds(p8,a3,0).
holdsbonds(p6,a12,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
