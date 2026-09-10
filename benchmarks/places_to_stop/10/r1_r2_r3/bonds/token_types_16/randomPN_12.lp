%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a13).
ptarc(p2,t0,a9).
ptarc(p3,t7,a10).
ptarc(p4,t3,a1).
ptarc(p5,t4,a9).
ptarc(p6,t5,a7).
ptarcb(p6,t5,a15,a4).
ptarc(p7,t6,a9).
ptarc(p8,t2,a15).
ptarc(p9,t1,a10).
tparc(t0,p5,a9).
tparc(t1,p3,a10).
tparc(t2,p6,a15).
tparc(t3,p1,a1).
tparc(t4,p7,a9).
tparc(t5,p2,a7).
tparcb(t5,p2,a15,a4).
tparc(t6,p4,a9).
tparc(t7,p8,a10).
tparc(t8,p9,a13).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a9,0).
holds(p3,a10,0).
holds(p4,a1,0).
holds(p6,a7,0).
holdsbonds(p6,a15,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
