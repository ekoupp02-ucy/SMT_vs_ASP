%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a1).
ptarc(p2,t2,a0).
ptarc(p3,t7,a0).
ptarc(p4,t1,a12).
ptarcb(p4,t1,a0,a9).
ptarc(p5,t4,a0).
ptarc(p6,t5,a12).
ptarc(p7,t6,a8).
ptarc(p8,t0,a8).
ptarc(p9,t8,a8).
tparc(t0,p7,a8).
tparc(t1,p2,a12).
tparcb(t1,p2,a0,a9).
tparc(t2,p5,a0).
tparc(t3,p4,a1).
tparc(t4,p3,a0).
tparc(t5,p1,a12).
tparc(t6,p9,a8).
tparc(t7,p8,a0).
tparc(t8,p6,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p4,a12,0).
holds(p7,a8,0).
holdsbonds(p4,a0,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
