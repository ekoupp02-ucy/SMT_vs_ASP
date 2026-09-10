%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p0,t2,a3).
ptarc(p0,t3,a3).
ptarc(p0,t4,a4).
ptarc(p0,t4,a5).
ptarc(p0,t4,a1).
ptarc(p0,t4,a2).
ptarc(p2,t1,a4).
ptarc(p3,t0,a5).
ptarc(p4,t5,a4).
ptarc(p5,t6,a3).
ptarc(p6,t7,a5).
ptarc(p7,t1,a5).
ptarc(p8,t8,a3).
ptarc(p9,t9,a5).
tparc(t0,p9,a5).
tparc(t1,p2,a4).
tparc(t1,p6,a5).
tparc(t1,p7,a2).
tparc(t2,p5,a3).
tparc(t3,p5,a3).
tparc(t4,p2,a4).
tparc(t4,p2,a2).
tparc(t4,p7,a1).
tparc(t4,p7,a5).
tparc(t5,p1,a4).
tparc(t6,p8,a3).
tparc(t7,p4,a5).
tparc(t8,p3,a3).
tparc(t9,p1,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
