%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a10).
ptarc(p2,t5,a10).
ptarc(p3,t4,a2).
ptarc(p4,t7,a7).
ptarc(p5,t8,a2).
ptarc(p6,t2,a2).
ptarc(p7,t6,a8).
ptarcb(p7,t6,a11,a2).
ptarc(p8,t3,a15).
ptarc(p9,t0,a7).
tparc(t0,p4,a7).
tparc(t1,p2,a10).
tparc(t2,p3,a2).
tparc(t3,p1,a15).
tparc(t4,p7,a2).
tparc(t5,p6,a10).
tparc(t6,p5,a8).
tparcb(t6,p5,a11,a2).
tparc(t7,p8,a7).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p4,a7,0).
holds(p7,a8,0).
holds(p8,a15,0).
holdsbonds(p7,a11,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
