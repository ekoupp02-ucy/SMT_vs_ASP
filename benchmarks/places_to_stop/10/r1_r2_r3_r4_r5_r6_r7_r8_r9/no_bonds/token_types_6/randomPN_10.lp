%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p2,t3,a2).
ptarc(p3,t1,a2).
ptarc(p3,t2,a0).
ptarc(p4,t2,a5).
ptarc(p4,t4,a2).
ptarc(p5,t1,a3).
ptarc(p7,t0,a4).
ptarc(p7,t0,a5).
ptarc(p7,t0,a3).
ptarc(p7,t0,a1).
ptarc(p7,t0,a0).
ptarc(p7,t0,a2).
ptarc(p8,t1,a1).
ptarc(p9,t5,a2).
tparc(t0,p1,a1).
tparc(t0,p1,a4).
tparc(t0,p3,a0).
tparc(t0,p4,a2).
tparc(t0,p4,a5).
tparc(t0,p5,a3).
tparc(t1,p2,a2).
tparc(t1,p6,a3).
tparc(t1,p6,a1).
tparc(t2,p7,a5).
tparc(t2,p7,a0).
tparc(t2,p7,a2).
tparc(t3,p2,a2).
tparc(t4,p4,a2).
tparc(t5,p8,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p3,a0,0).
holds(p4,a5,0).
holds(p5,a3,0).
holds(p7,a1,0).
holds(p7,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
