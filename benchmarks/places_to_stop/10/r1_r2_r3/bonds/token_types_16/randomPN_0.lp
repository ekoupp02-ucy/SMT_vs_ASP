%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a9).
ptarc(p2,t1,a15).
ptarc(p3,t3,a5).
ptarc(p4,t5,a6).
ptarcb(p4,t5,a1,a5).
ptarc(p5,t6,a9).
ptarc(p6,t0,a10).
ptarc(p7,t4,a0).
ptarc(p8,t7,a10).
ptarc(p9,t8,a10).
tparc(t0,p9,a10).
tparc(t1,p1,a15).
tparc(t2,p5,a9).
tparc(t3,p4,a5).
tparc(t4,p3,a0).
tparc(t5,p6,a6).
tparcb(t5,p6,a1,a5).
tparc(t6,p7,a9).
tparc(t7,p2,a10).
tparc(t8,p8,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a15,0).
holds(p4,a6,0).
holds(p6,a10,0).
holds(p7,a0,0).
holdsbonds(p4,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
