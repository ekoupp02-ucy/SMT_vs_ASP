%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a15).
ptarc(p2,t2,a0).
ptarc(p3,t0,a4).
ptarc(p4,t3,a0).
ptarc(p5,t4,a10).
ptarc(p6,t5,a0).
ptarc(p7,t6,a13).
ptarcb(p7,t6,a14,a8).
ptarc(p8,t7,a15).
ptarc(p9,t8,a10).
tparc(t0,p1,a4).
tparc(t1,p8,a15).
tparc(t2,p4,a0).
tparc(t3,p6,a0).
tparc(t4,p9,a10).
tparc(t5,p3,a0).
tparc(t6,p2,a13).
tparcb(t6,p2,a14,a8).
tparc(t7,p5,a15).
tparc(t8,p7,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a0,0).
holds(p3,a4,0).
holds(p5,a10,0).
holds(p7,a13,0).
holdsbonds(p7,a14,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
