%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p2,t1,a4).
ptarc(p2,t1,a7).
ptarc(p2,t6,a8).
ptarc(p2,t6,a2).
ptarc(p3,t8,a3).
ptarc(p4,t2,a3).
ptarc(p5,t4,a8).
ptarcb(p5,t4,a5,a9).
ptarc(p6,t5,a1).
ptarc(p7,t7,a3).
ptarc(p9,t0,a1).
tparc(t0,p6,a1).
tparc(t1,p8,a4).
tparc(t1,p1,a7).
tparc(t2,p7,a3).
tparc(t3,p4,a4).
tparc(t4,p2,a8).
tparcb(t4,p2,a5,a9).
tparc(t5,p5,a1).
tparc(t6,p1,a2).
tparc(t6,p8,a8).
tparc(t7,p3,a3).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p2,a2,0).
holds(p2,a7,0).
holds(p2,a8,0).
holds(p3,a3,0).
holds(p6,a1,0).
holdsbonds(p5,a5,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
