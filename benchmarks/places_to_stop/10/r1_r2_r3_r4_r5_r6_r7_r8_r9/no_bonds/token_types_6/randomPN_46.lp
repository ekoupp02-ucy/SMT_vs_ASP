%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a2).
ptarc(p2,t1,a2).
ptarc(p2,t7,a0).
ptarc(p3,t0,a2).
ptarc(p3,t0,a3).
ptarc(p3,t0,a0).
ptarc(p3,t0,a1).
ptarc(p3,t0,a4).
ptarc(p5,t0,a5).
ptarc(p5,t3,a4).
ptarc(p6,t1,a4).
ptarc(p7,t2,a5).
ptarc(p8,t4,a4).
ptarc(p9,t5,a4).
tparc(t0,p1,a1).
tparc(t0,p1,a5).
tparc(t0,p2,a0).
tparc(t0,p2,a2).
tparc(t0,p4,a3).
tparc(t0,p6,a4).
tparc(t1,p2,a2).
tparc(t1,p5,a4).
tparc(t2,p3,a5).
tparc(t3,p3,a4).
tparc(t4,p7,a4).
tparc(t5,p2,a4).
tparc(t6,p8,a2).
tparc(t7,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a0,0).
holds(p3,a1,0).
holds(p3,a3,0).
holds(p3,a4,0).
holds(p5,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
