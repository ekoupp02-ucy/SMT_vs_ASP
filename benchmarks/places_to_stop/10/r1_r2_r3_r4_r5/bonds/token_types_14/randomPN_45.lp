%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a12).
ptarc(p2,t8,a3).
ptarcb(p2,t8,a11,a7).
ptarc(p3,t2,a3).
ptarc(p4,t3,a8).
ptarc(p5,t0,a13).
ptarc(p6,t4,a10).
ptarc(p7,t1,a8).
ptarc(p8,t7,a13).
ptarc(p9,t6,a2).
tparc(t0,p8,a13).
tparc(t1,p4,a8).
tparc(t2,p2,a3).
tparc(t3,p1,a8).
tparc(t4,p5,a10).
tparc(t5,p6,a12).
tparc(t6,p7,a2).
tparc(t7,p3,a13).
tparc(t8,p9,a3).
tparcb(t8,p9,a11,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a12,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a3,0).
holds(p4,a8,0).
holds(p5,a13,0).
holds(p6,a10,0).
holds(p9,a2,0).
holdsbonds(p2,a11,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
