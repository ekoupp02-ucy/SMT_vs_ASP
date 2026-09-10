%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a9).
ptarc(p2,t6,a0).
ptarc(p3,t1,a7).
ptarc(p4,t7,a9).
ptarc(p5,t5,a4).
ptarc(p6,t4,a11).
ptarcb(p6,t4,a14,a2).
ptarc(p7,t2,a4).
ptarc(p8,t0,a10).
ptarc(p9,t8,a10).
tparc(t0,p9,a10).
tparc(t1,p1,a7).
tparc(t2,p5,a4).
tparc(t3,p4,a9).
tparc(t4,p3,a11).
tparcb(t4,p3,a14,a2).
tparc(t5,p6,a4).
tparc(t6,p7,a0).
tparc(t7,p8,a9).
tparc(t8,p2,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a15,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a0,0).
holds(p3,a7,0).
holds(p5,a4,0).
holds(p6,a11,0).
holds(p8,a10,0).
holdsbonds(p6,a14,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
