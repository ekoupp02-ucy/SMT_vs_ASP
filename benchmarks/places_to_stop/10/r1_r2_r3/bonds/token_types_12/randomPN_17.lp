%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a8).
ptarc(p2,t0,a3).
ptarc(p3,t4,a8).
ptarc(p4,t3,a2).
ptarc(p5,t2,a2).
ptarc(p6,t5,a3).
ptarc(p7,t6,a3).
ptarc(p8,t7,a1).
ptarc(p9,t8,a3).
ptarcb(p9,t8,a11,a3).
tparc(t0,p7,a3).
tparc(t1,p3,a8).
tparc(t2,p4,a2).
tparc(t3,p2,a2).
tparc(t4,p5,a8).
tparc(t5,p9,a3).
tparc(t6,p6,a3).
tparc(t7,p1,a1).
tparc(t8,p8,a3).
tparcb(t8,p8,a11,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a2,0).
holds(p8,a1,0).
holdsbonds(p9,a11,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
