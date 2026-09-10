%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t4,a2).
ptarc(p2,t4,a0).
ptarc(p2,t4,a4).
ptarc(p5,t2,a0).
ptarc(p6,t3,a2).
ptarc(p7,t0,a2).
ptarc(p7,t0,a4).
ptarc(p7,t0,a3).
ptarc(p8,t0,a0).
ptarc(p8,t0,a1).
ptarc(p8,t0,a5).
ptarc(p9,t5,a3).
tparc(t0,p3,a5).
tparc(t0,p3,a0).
tparc(t0,p6,a2).
tparc(t0,p6,a4).
tparc(t0,p9,a1).
tparc(t0,p9,a3).
tparc(t1,p2,a0).
tparc(t2,p1,a0).
tparc(t3,p5,a2).
tparc(t4,p7,a2).
tparc(t4,p7,a4).
tparc(t4,p8,a0).
tparc(t5,p4,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p2,a2,0).
holds(p2,a4,0).
holds(p7,a3,0).
holds(p8,a1,0).
holds(p8,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
