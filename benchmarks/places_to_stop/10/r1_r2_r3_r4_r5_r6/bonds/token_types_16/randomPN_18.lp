%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a15).
ptarc(p2,t0,a7).
ptarc(p3,t6,a2).
ptarc(p4,t3,a11).
ptarc(p5,t1,a2).
ptarc(p6,t5,a1).
ptarcb(p6,t5,a11,a3).
ptarc(p7,t7,a2).
ptarc(p8,t2,a2).
ptarc(p9,t8,a2).
tparc(t0,p1,a7).
tparc(t1,p3,a2).
tparc(t2,p9,a2).
tparc(t3,p6,a11).
tparc(t4,p5,a15).
tparc(t5,p2,a1).
tparcb(t5,p2,a11,a3).
tparc(t6,p7,a2).
tparc(t7,p8,a2).
tparc(t8,p4,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a7,0).
holds(p3,a2,0).
holds(p6,a1,0).
holdsbonds(p6,a11,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
