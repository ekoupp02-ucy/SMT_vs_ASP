%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a7).
ptarc(p2,t3,a13).
ptarc(p3,t2,a13).
ptarc(p4,t4,a13).
ptarc(p5,t0,a3).
ptarc(p6,t5,a1).
ptarc(p7,t6,a2).
ptarcb(p7,t6,a13,a5).
ptarc(p8,t7,a3).
ptarc(p9,t1,a13).
tparc(t0,p8,a3).
tparc(t1,p3,a13).
tparc(t2,p2,a13).
tparc(t3,p4,a13).
tparc(t4,p5,a13).
tparc(t5,p1,a1).
tparc(t6,p6,a2).
tparcb(t6,p6,a13,a5).
tparc(t7,p7,a3).
tparc(t8,p9,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p5,a3,0).
holds(p6,a1,0).
holds(p7,a2,0).
holdsbonds(p7,a13,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
