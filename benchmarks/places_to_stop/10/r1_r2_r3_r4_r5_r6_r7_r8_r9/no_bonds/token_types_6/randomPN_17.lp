%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a5).
ptarc(p0,t6,a5).
ptarc(p2,t3,a2).
ptarc(p3,t1,a4).
ptarc(p3,t8,a4).
ptarc(p3,t8,a0).
ptarc(p4,t2,a2).
ptarc(p4,t5,a5).
ptarc(p5,t0,a2).
ptarc(p6,t7,a0).
ptarc(p7,t7,a3).
ptarc(p8,t9,a2).
ptarc(p9,t7,a4).
tparc(t0,p2,a2).
tparc(t1,p1,a4).
tparc(t2,p8,a2).
tparc(t3,p3,a2).
tparc(t4,p4,a5).
tparc(t5,p2,a5).
tparc(t6,p5,a5).
tparc(t7,p1,a0).
tparc(t7,p7,a3).
tparc(t7,p7,a4).
tparc(t8,p6,a0).
tparc(t8,p9,a4).
tparc(t9,p2,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a5,0).
holds(p2,a2,0).
holds(p3,a0,0).
holds(p3,a4,0).
holds(p7,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
