%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a10).
ptarc(p2,t1,a12).
ptarcb(p2,t1,a4,a5).
ptarc(p4,t0,a13).
ptarc(p5,t6,a4).
ptarc(p6,t4,a13).
ptarc(p7,t2,a8).
ptarc(p8,t3,a2).
ptarc(p9,t7,a8).
tparc(t0,p6,a13).
tparc(t1,p1,a12).
tparcb(t1,p1,a4,a5).
tparc(t2,p9,a8).
tparc(t3,p3,a2).
tparc(t4,p2,a13).
tparc(t5,p7,a10).
tparc(t6,p8,a4).
tparc(t7,p4,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a12,0).
holds(p4,a13,0).
holds(p7,a8,0).
holds(p8,a2,0).
holdsbonds(p2,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
