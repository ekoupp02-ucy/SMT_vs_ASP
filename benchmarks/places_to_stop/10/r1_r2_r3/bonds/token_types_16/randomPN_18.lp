%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p2,t3,a4).
ptarc(p3,t2,a4).
ptarc(p4,t4,a4).
ptarc(p5,t0,a9).
ptarc(p6,t8,a9).
ptarc(p7,t6,a15).
ptarc(p8,t7,a2).
ptarcb(p8,t7,a13,a5).
ptarc(p9,t5,a5).
tparc(t0,p6,a9).
tparc(t1,p3,a4).
tparc(t2,p2,a4).
tparc(t3,p4,a4).
tparc(t4,p5,a4).
tparc(t5,p8,a5).
tparc(t6,p1,a15).
tparc(t7,p7,a2).
tparcb(t7,p7,a13,a5).
tparc(t8,p9,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a14,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p5,a9,0).
holds(p7,a15,0).
holds(p8,a2,0).
holdsbonds(p8,a13,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
