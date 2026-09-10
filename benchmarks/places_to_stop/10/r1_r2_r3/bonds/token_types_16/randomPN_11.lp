%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p2,t0,a10).
ptarc(p3,t7,a4).
ptarc(p4,t8,a2).
ptarcb(p4,t8,a6,a9).
ptarc(p5,t4,a9).
ptarc(p6,t5,a11).
ptarc(p7,t6,a10).
ptarc(p8,t2,a10).
ptarc(p9,t3,a11).
tparc(t0,p7,a10).
tparc(t1,p3,a4).
tparc(t2,p2,a10).
tparc(t3,p6,a11).
tparc(t4,p4,a9).
tparc(t5,p1,a11).
tparc(t6,p5,a10).
tparc(t7,p8,a4).
tparc(t8,p9,a2).
tparcb(t8,p9,a6,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a10,0).
holds(p4,a2,0).
holds(p6,a11,0).
holdsbonds(p4,a6,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
