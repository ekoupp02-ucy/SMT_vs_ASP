%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a2).
ptarc(p2,t6,a8).
ptarc(p3,t5,a8).
ptarc(p4,t3,a8).
ptarc(p5,t2,a8).
ptarc(p6,t0,a9).
ptarc(p7,t1,a12).
ptarc(p8,t7,a8).
ptarc(p9,t8,a5).
ptarcb(p9,t8,a2,a9).
tparc(t0,p9,a9).
tparc(t1,p1,a12).
tparc(t2,p4,a8).
tparc(t3,p3,a8).
tparc(t4,p5,a2).
tparc(t5,p8,a8).
tparc(t6,p7,a8).
tparc(t7,p6,a8).
tparc(t8,p2,a5).
tparcb(t8,p2,a2,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a8,0).
holds(p7,a12,0).
holds(p9,a5,0).
holdsbonds(p9,a2,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
