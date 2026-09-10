%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a8).
ptarc(p2,t5,a10).
ptarc(p3,t4,a12).
ptarc(p4,t7,a0).
ptarc(p5,t8,a12).
ptarc(p6,t3,a0).
ptarc(p7,t6,a8).
ptarcb(p7,t6,a11,a3).
ptarc(p8,t0,a12).
ptarc(p9,t2,a2).
tparc(t0,p3,a12).
tparc(t1,p7,a8).
tparc(t2,p1,a2).
tparc(t3,p4,a0).
tparc(t4,p5,a12).
tparc(t5,p6,a10).
tparc(t6,p2,a8).
tparcb(t6,p2,a11,a3).
tparc(t7,p8,a0).
tparc(t8,p9,a12).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a13,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a10,0).
holds(p3,a12,0).
holds(p4,a0,0).
holds(p9,a2,0).
holdsbonds(p7,a11,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
