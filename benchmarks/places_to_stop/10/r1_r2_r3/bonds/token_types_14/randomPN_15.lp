%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a12).
ptarc(p2,t1,a1).
ptarc(p3,t7,a6).
ptarc(p4,t3,a2).
ptarc(p5,t0,a2).
ptarc(p6,t6,a12).
ptarcb(p6,t6,a12,a4).
ptarc(p7,t5,a6).
ptarc(p8,t4,a10).
ptarc(p9,t8,a10).
tparc(t0,p4,a2).
tparc(t1,p1,a1).
tparc(t2,p6,a12).
tparc(t3,p2,a2).
tparc(t4,p9,a10).
tparc(t5,p3,a6).
tparc(t6,p7,a12).
tparcb(t6,p7,a12,a4).
tparc(t7,p8,a6).
tparc(t8,p5,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a1,0).
holds(p3,a6,0).
holds(p4,a2,0).
holds(p8,a10,0).
holdsbonds(p6,a12,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
