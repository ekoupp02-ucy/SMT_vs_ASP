%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a9).
ptarc(p2,t4,a8).
ptarc(p2,t7,a2).
ptarc(p3,t2,a8).
ptarc(p4,t6,a9).
ptarcb(p4,t6,a11,a3).
ptarc(p5,t5,a8).
ptarc(p6,t0,a9).
ptarc(p7,t1,a8).
ptarc(p8,t8,a9).
ptarc(p9,t9,a8).
tparc(t0,p1,a9).
tparc(t1,p3,a8).
tparc(t2,p9,a8).
tparc(t3,p4,a9).
tparc(t4,p5,a8).
tparc(t5,p6,a8).
tparc(t6,p8,a9).
tparcb(t6,p8,a11,a3).
tparc(t7,p5,a2).
tparc(t8,p7,a9).
tparc(t9,p2,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a2,0).
holds(p2,a8,0).
holdsbonds(p4,a11,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
