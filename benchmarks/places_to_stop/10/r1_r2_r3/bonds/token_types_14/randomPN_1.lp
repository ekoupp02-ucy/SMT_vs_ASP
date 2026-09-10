%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p2,t0,a5).
ptarc(p3,t5,a11).
ptarcb(p3,t5,a10,a2).
ptarc(p4,t3,a8).
ptarc(p5,t6,a1).
ptarc(p6,t1,a8).
ptarc(p7,t4,a5).
ptarc(p8,t7,a5).
ptarc(p9,t8,a5).
tparc(t0,p8,a5).
tparc(t1,p4,a8).
tparc(t2,p3,a2).
tparc(t3,p2,a8).
tparc(t4,p1,a5).
tparc(t5,p6,a11).
tparcb(t5,p6,a10,a2).
tparc(t6,p7,a1).
tparc(t7,p9,a5).
tparc(t8,p5,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a5,0).
holds(p3,a11,0).
holds(p4,a8,0).
holds(p5,a1,0).
holdsbonds(p3,a10,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
