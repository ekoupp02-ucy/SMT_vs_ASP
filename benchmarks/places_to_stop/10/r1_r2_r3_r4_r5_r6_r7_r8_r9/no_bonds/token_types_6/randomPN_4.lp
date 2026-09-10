%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p2,t0,a1).
ptarc(p2,t6,a0).
ptarc(p2,t7,a0).
ptarc(p2,t8,a4).
ptarc(p3,t2,a0).
ptarc(p4,t3,a0).
ptarc(p5,t5,a4).
ptarc(p6,t3,a3).
ptarc(p7,t4,a0).
ptarc(p8,t9,a3).
ptarc(p9,t10,a0).
tparc(t0,p1,a1).
tparc(t1,p5,a4).
tparc(t2,p9,a0).
tparc(t3,p1,a0).
tparc(t3,p8,a3).
tparc(t4,p2,a0).
tparc(t5,p3,a4).
tparc(t6,p6,a0).
tparc(t7,p1,a0).
tparc(t8,p7,a4).
tparc(t9,p4,a3).
tparc(t10,p2,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a0,0).
holds(p2,a1,0).
holds(p6,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
