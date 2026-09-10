%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a4).
ptarcb(p2,t1,a2,a8).
ptarc(p4,t2,a9).
ptarc(p5,t3,a3).
ptarc(p6,t0,a3).
ptarc(p7,t5,a0).
ptarc(p8,t6,a8).
ptarc(p9,t7,a4).
tparc(t0,p5,a3).
tparcb(t1,p8,a2,a8).
tparc(t2,p2,a9).
tparc(t3,p4,a3).
tparc(t4,p9,a4).
tparc(t5,p6,a0).
tparc(t6,p3,a8).
tparc(t7,p7,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p4,a9,0).
holds(p5,a3,0).
holds(p7,a0,0).
holdsbonds(p2,a2,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
