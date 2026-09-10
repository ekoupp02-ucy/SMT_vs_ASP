%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a0).
ptarc(p0,t1,a1).
ptarc(p0,t6,a3).
ptarc(p3,t2,a4).
ptarc(p3,t2,a0).
ptarc(p3,t2,a1).
ptarc(p4,t1,a2).
ptarc(p4,t4,a2).
ptarc(p5,t3,a1).
ptarc(p6,t0,a5).
ptarc(p6,t0,a1).
ptarc(p6,t0,a4).
ptarc(p7,t1,a4).
ptarc(p8,t5,a1).
ptarc(p9,t7,a1).
tparc(t0,p1,a0).
tparc(t0,p6,a5).
tparc(t0,p8,a1).
tparc(t0,p8,a4).
tparc(t1,p1,a2).
tparc(t1,p3,a4).
tparc(t1,p5,a1).
tparc(t2,p2,a1).
tparc(t2,p2,a0).
tparc(t2,p7,a4).
tparc(t3,p9,a1).
tparc(t4,p1,a2).
tparc(t5,p3,a1).
tparc(t6,p3,a3).
tparc(t7,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p3,a4,0).
holds(p4,a2,0).
holds(p6,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
