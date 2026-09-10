%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p0,t8,a0).
ptarc(p2,t6,a4).
ptarc(p3,t0,a4).
ptarc(p3,t5,a1).
ptarc(p4,t3,a4).
ptarc(p5,t4,a1).
ptarc(p6,t7,a4).
ptarc(p7,t1,a5).
ptarc(p7,t1,a2).
ptarc(p7,t1,a4).
ptarc(p7,t1,a3).
ptarc(p8,t2,a3).
ptarc(p8,t8,a2).
tparc(t0,p4,a4).
tparc(t1,p1,a4).
tparc(t1,p1,a2).
tparc(t1,p9,a5).
tparc(t1,p9,a3).
tparc(t2,p5,a1).
tparc(t2,p8,a3).
tparc(t3,p2,a4).
tparc(t4,p3,a1).
tparc(t5,p4,a1).
tparc(t6,p6,a4).
tparc(t7,p7,a4).
tparc(t8,p5,a0).
tparc(t8,p8,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p2,a4,0).
holds(p7,a2,0).
holds(p7,a3,0).
holds(p7,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
