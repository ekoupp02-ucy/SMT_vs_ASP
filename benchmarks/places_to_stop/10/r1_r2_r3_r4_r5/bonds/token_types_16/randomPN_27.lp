%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a5).
ptarc(p2,t1,a15).
ptarc(p3,t8,a4).
ptarc(p4,t3,a10).
ptarc(p5,t2,a9).
ptarcb(p5,t2,a14,a4).
ptarc(p6,t5,a4).
ptarc(p7,t6,a10).
ptarc(p8,t7,a5).
ptarc(p9,t0,a10).
tparc(t0,p4,a10).
tparc(t1,p1,a15).
tparc(t2,p6,a9).
tparcb(t2,p6,a14,a4).
tparc(t3,p7,a10).
tparc(t4,p8,a5).
tparc(t5,p3,a4).
tparc(t6,p2,a10).
tparc(t7,p5,a5).
tparc(t8,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a15,0).
holds(p4,a10,0).
holds(p5,a9,0).
holdsbonds(p5,a14,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
