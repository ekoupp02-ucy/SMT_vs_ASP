%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p0,t4,a3).
ptarc(p0,t4,a5).
ptarc(p0,t4,a4).
ptarc(p0,t4,a2).
ptarc(p2,t2,a3).
ptarc(p2,t5,a0).
ptarc(p3,t0,a1).
ptarc(p3,t0,a4).
ptarc(p3,t0,a0).
ptarc(p3,t0,a2).
ptarc(p5,t3,a3).
ptarc(p7,t3,a0).
ptarc(p8,t1,a3).
ptarc(p9,t6,a2).
tparc(t0,p1,a4).
tparc(t0,p1,a2).
tparc(t0,p4,a1).
tparc(t0,p6,a0).
tparc(t1,p5,a3).
tparc(t1,p7,a2).
tparc(t2,p3,a3).
tparc(t3,p2,a0).
tparc(t3,p2,a3).
tparc(t4,p4,a5).
tparc(t4,p6,a3).
tparc(t4,p6,a4).
tparc(t4,p9,a2).
tparc(t5,p2,a0).
tparc(t6,p8,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a0,0).
holds(p3,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
