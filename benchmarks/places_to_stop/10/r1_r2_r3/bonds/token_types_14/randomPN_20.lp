%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a7).
ptarc(p2,t1,a13).
ptarc(p3,t2,a13).
ptarc(p4,t7,a7).
ptarc(p5,t5,a5).
ptarc(p6,t4,a5).
ptarc(p7,t6,a10).
ptarcb(p7,t6,a13,a8).
ptarc(p8,t0,a3).
ptarc(p9,t8,a3).
tparc(t0,p9,a3).
tparc(t1,p3,a13).
tparc(t2,p7,a13).
tparc(t3,p4,a7).
tparc(t4,p2,a5).
tparc(t5,p6,a5).
tparc(t6,p1,a10).
tparcb(t6,p1,a13,a8).
tparc(t7,p8,a7).
tparc(t8,p5,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p5,a5,0).
holds(p7,a10,0).
holds(p8,a3,0).
holdsbonds(p7,a13,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
