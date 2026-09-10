%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p0,t1,a1).
ptarc(p0,t1,a0).
ptarc(p0,t1,a3).
ptarc(p0,t1,a4).
ptarc(p0,t3,a1).
ptarc(p2,t4,a0).
ptarc(p3,t2,a0).
ptarc(p4,t0,a2).
ptarc(p5,t5,a0).
ptarc(p5,t5,a2).
ptarc(p5,t5,a3).
ptarc(p6,t7,a2).
ptarc(p9,t6,a5).
tparc(t0,p6,a2).
tparc(t1,p1,a3).
tparc(t1,p1,a1).
tparc(t1,p7,a4).
tparc(t1,p7,a2).
tparc(t1,p8,a0).
tparc(t2,p2,a0).
tparc(t3,p3,a1).
tparc(t4,p4,a0).
tparc(t5,p1,a2).
tparc(t5,p7,a3).
tparc(t5,p8,a0).
tparc(t6,p5,a5).
tparc(t7,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p9,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
