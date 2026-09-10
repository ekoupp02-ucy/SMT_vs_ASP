%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a1).
ptarc(p2,t1,a5).
ptarc(p2,t2,a4).
ptarc(p2,t7,a0).
ptarc(p3,t6,a0).
ptarc(p4,t0,a1).
ptarc(p4,t0,a4).
ptarc(p4,t0,a0).
ptarc(p4,t0,a2).
ptarc(p5,t5,a3).
ptarc(p6,t3,a4).
ptarc(p7,t9,a2).
ptarc(p8,t8,a1).
ptarc(p9,t1,a2).
tparc(t0,p3,a1).
tparc(t0,p3,a0).
tparc(t0,p1,a4).
tparc(t0,p7,a2).
tparc(t1,p1,a2).
tparc(t1,p1,a5).
tparc(t2,p3,a4).
tparc(t3,p2,a4).
tparc(t4,p8,a1).
tparc(t5,p4,a3).
tparc(t6,p6,a0).
tparc(t7,p1,a0).
tparc(t8,p5,a1).
tparc(t9,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a0,0).
holds(p2,a4,0).
holds(p2,a5,0).
holds(p4,a2,0).
holds(p5,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
