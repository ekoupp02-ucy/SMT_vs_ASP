%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p0,t1,a0).
ptarc(p2,t3,a0).
ptarc(p2,t7,a5).
ptarc(p2,t8,a4).
ptarc(p3,t2,a0).
ptarc(p4,t4,a3).
ptarc(p5,t5,a3).
ptarc(p6,t6,a0).
ptarc(p7,t6,a5).
ptarc(p8,t0,a3).
ptarc(p9,t9,a4).
tparc(t0,p5,a3).
tparc(t1,p6,a0).
tparc(t1,p7,a5).
tparc(t2,p2,a0).
tparc(t3,p1,a0).
tparc(t4,p1,a3).
tparc(t5,p4,a3).
tparc(t6,p3,a5).
tparc(t6,p3,a0).
tparc(t7,p1,a5).
tparc(t8,p9,a4).
tparc(t9,p8,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p2,a4,0).
holds(p4,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
