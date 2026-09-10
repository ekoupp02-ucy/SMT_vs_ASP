%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a8).
ptarc(p2,t4,a3).
ptarc(p3,t2,a3).
ptarc(p4,t8,a2).
ptarcb(p4,t8,a2,a5).
ptarc(p5,t3,a2).
ptarc(p6,t5,a3).
ptarc(p7,t0,a3).
ptarc(p8,t7,a8).
ptarc(p9,t1,a1).
tparc(t0,p3,a3).
tparc(t1,p1,a1).
tparc(t2,p2,a3).
tparc(t3,p4,a2).
tparc(t4,p6,a3).
tparc(t5,p5,a3).
tparc(t6,p8,a8).
tparc(t7,p7,a8).
tparc(t8,p9,a2).
tparcb(t8,p9,a2,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a3,0).
holds(p9,a1,0).
holdsbonds(p4,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
