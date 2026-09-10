%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p2,t5,a1).
ptarc(p3,t2,a1).
ptarc(p4,t1,a13).
ptarc(p5,t4,a13).
ptarc(p6,t8,a8).
ptarc(p7,t7,a1).
ptarcb(p7,t7,a10,a8).
ptarc(p8,t6,a8).
ptarc(p9,t0,a15).
tparc(t0,p1,a15).
tparc(t1,p5,a13).
tparc(t2,p2,a1).
tparc(t3,p4,a4).
tparc(t4,p3,a13).
tparc(t5,p7,a1).
tparc(t6,p6,a8).
tparc(t7,p8,a1).
tparcb(t7,p8,a10,a8).
tparc(t8,p9,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a14,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a1,0).
holds(p4,a13,0).
holds(p9,a15,0).
holdsbonds(p7,a10,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
