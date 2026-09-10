%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a10).
ptarc(p2,t5,a10).
ptarc(p3,t2,a10).
ptarc(p4,t3,a3).
ptarc(p5,t6,a13).
ptarc(p6,t4,a13).
ptarc(p7,t0,a12).
ptarc(p8,t7,a12).
ptarc(p9,t8,a10).
ptarcb(p9,t8,a4,a8).
tparc(t0,p8,a12).
tparc(t1,p3,a10).
tparc(t2,p9,a10).
tparc(t3,p1,a3).
tparc(t4,p5,a13).
tparc(t5,p6,a10).
tparc(t6,p7,a13).
tparc(t7,p4,a12).
tparc(t8,p2,a10).
tparcb(t8,p2,a4,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p4,a3,0).
holds(p5,a13,0).
holds(p7,a12,0).
holdsbonds(p9,a4,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
