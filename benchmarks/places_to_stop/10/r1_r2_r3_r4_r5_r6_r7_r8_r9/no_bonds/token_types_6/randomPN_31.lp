%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t3,a5).
ptarc(p2,t3,a0).
ptarc(p2,t3,a4).
ptarc(p3,t1,a4).
ptarc(p4,t1,a1).
ptarc(p5,t2,a1).
ptarc(p6,t4,a5).
ptarc(p7,t0,a2).
ptarc(p7,t0,a0).
ptarc(p7,t0,a3).
ptarc(p8,t4,a0).
tparc(t0,p1,a0).
tparc(t0,p1,a3).
tparc(t0,p9,a2).
tparc(t1,p2,a0).
tparc(t1,p3,a4).
tparc(t1,p5,a1).
tparc(t2,p4,a1).
tparc(t3,p6,a5).
tparc(t3,p8,a0).
tparc(t3,p8,a4).
tparc(t4,p7,a0).
tparc(t4,p7,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p2,a4,0).
holds(p2,a5,0).
holds(p4,a1,0).
holds(p7,a2,0).
holds(p7,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
