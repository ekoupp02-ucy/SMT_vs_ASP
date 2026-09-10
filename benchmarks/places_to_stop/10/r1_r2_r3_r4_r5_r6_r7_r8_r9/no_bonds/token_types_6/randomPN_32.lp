%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p0,t5,a5).
ptarc(p2,t0,a3).
ptarc(p2,t0,a2).
ptarc(p2,t4,a0).
ptarc(p2,t8,a0).
ptarc(p2,t8,a5).
ptarc(p2,t8,a2).
ptarc(p2,t10,a4).
ptarc(p3,t4,a4).
ptarc(p4,t2,a4).
ptarc(p5,t3,a3).
ptarc(p6,t6,a4).
ptarc(p7,t7,a4).
ptarc(p9,t9,a3).
tparc(t0,p1,a2).
tparc(t0,p8,a3).
tparc(t1,p6,a4).
tparc(t2,p2,a4).
tparc(t3,p3,a3).
tparc(t4,p4,a0).
tparc(t4,p4,a4).
tparc(t5,p5,a5).
tparc(t6,p7,a4).
tparc(t7,p3,a4).
tparc(t8,p1,a2).
tparc(t8,p1,a0).
tparc(t8,p8,a5).
tparc(t9,p2,a3).
tparc(t10,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a0,0).
holds(p2,a2,0).
holds(p2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
