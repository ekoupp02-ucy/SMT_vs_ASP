%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a0).
ptarc(p0,t0,a4).
ptarc(p0,t0,a2).
ptarc(p0,t1,a2).
ptarc(p0,t4,a1).
ptarc(p2,t2,a3).
ptarc(p3,t1,a1).
ptarc(p4,t1,a3).
ptarc(p5,t2,a5).
ptarc(p6,t3,a2).
ptarc(p6,t3,a5).
ptarc(p6,t3,a0).
ptarc(p7,t2,a0).
ptarc(p8,t5,a3).
ptarc(p9,t6,a0).
tparc(t0,p6,a4).
tparc(t0,p9,a2).
tparc(t0,p9,a0).
tparc(t1,p1,a2).
tparc(t1,p3,a1).
tparc(t1,p8,a3).
tparc(t2,p1,a0).
tparc(t2,p1,a5).
tparc(t2,p1,a3).
tparc(t3,p5,a5).
tparc(t3,p7,a0).
tparc(t3,p7,a2).
tparc(t4,p6,a1).
tparc(t5,p4,a3).
tparc(t6,p2,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p2,a3,0).
holds(p5,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
