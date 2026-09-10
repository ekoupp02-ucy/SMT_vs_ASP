%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p2,t5,a3).
ptarc(p3,t4,a1).
ptarc(p4,t0,a11).
ptarc(p5,t1,a3).
ptarc(p6,t6,a3).
ptarc(p7,t7,a3).
ptarc(p8,t3,a8).
ptarc(p9,t8,a5).
ptarcb(p9,t8,a3,a8).
tparc(t0,p1,a11).
tparc(t1,p2,a3).
tparc(t2,p3,a1).
tparc(t3,p9,a8).
tparc(t4,p5,a1).
tparc(t5,p6,a3).
tparc(t6,p7,a3).
tparc(t7,p8,a3).
tparc(t8,p4,a5).
tparcb(t8,p4,a3,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p4,a11,0).
holds(p9,a5,0).
holdsbonds(p9,a3,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
