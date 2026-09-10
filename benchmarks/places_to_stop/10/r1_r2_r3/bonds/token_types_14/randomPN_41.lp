%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a5).
ptarc(p2,t0,a4).
ptarc(p3,t1,a3).
ptarc(p4,t3,a10).
ptarc(p5,t5,a1).
ptarc(p6,t4,a4).
ptarc(p7,t6,a4).
ptarc(p8,t2,a10).
ptarc(p9,t8,a3).
ptarcb(p9,t8,a11,a13).
tparc(t0,p7,a4).
tparc(t1,p9,a3).
tparc(t2,p4,a10).
tparc(t3,p3,a10).
tparc(t4,p2,a4).
tparc(t5,p6,a1).
tparc(t6,p1,a4).
tparc(t7,p8,a5).
tparc(t8,p5,a3).
tparcb(t8,p5,a11,a13).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a12,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a4,0).
holds(p3,a3,0).
holds(p4,a10,0).
holds(p5,a1,0).
holdsbonds(p9,a11,a13,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
