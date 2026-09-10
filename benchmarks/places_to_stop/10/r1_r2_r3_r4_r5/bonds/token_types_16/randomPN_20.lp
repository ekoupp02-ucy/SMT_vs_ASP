%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a4).
ptarc(p0,t8,a7).
ptarcb(p2,t0,a3,a8).
ptarc(p2,t5,a10).
ptarcb(p2,t5,a3,a9).
ptarcb(p4,t1,a11,a2).
ptarc(p5,t3,a2).
ptarc(p6,t4,a2).
ptarc(p6,t4,a11).
ptarc(p7,t7,a2).
ptarc(p8,t6,a7).
tparcb(t0,p3,a3,a8).
tparcb(t1,p5,a11,a2).
tparc(t2,p6,a4).
tparc(t3,p7,a2).
tparc(t4,p4,a11).
tparc(t4,p9,a2).
tparcb(t5,p1,a3,a9).
tparc(t5,p3,a10).
tparc(t6,p2,a7).
tparc(t7,p8,a2).
tparc(t8,p6,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a10,0).
holdsbonds(p2,a3,a8,0).
holdsbonds(p2,a3,a9,0).
holdsbonds(p4,a11,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
