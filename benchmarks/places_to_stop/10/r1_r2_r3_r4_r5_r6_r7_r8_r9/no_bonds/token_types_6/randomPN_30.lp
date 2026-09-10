%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t6,a2).
ptarc(p3,t7,a2).
ptarc(p4,t0,a0).
ptarc(p5,t3,a2).
ptarc(p6,t5,a0).
ptarc(p7,t4,a5).
ptarc(p8,t2,a2).
ptarc(p8,t2,a3).
ptarc(p8,t2,a0).
ptarc(p9,t0,a2).
tparc(t0,p6,a0).
tparc(t0,p6,a2).
tparc(t1,p5,a2).
tparc(t2,p3,a2).
tparc(t2,p4,a0).
tparc(t2,p4,a3).
tparc(t3,p2,a2).
tparc(t4,p1,a5).
tparc(t5,p7,a0).
tparc(t6,p8,a2).
tparc(t7,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p4,a0,0).
holds(p7,a5,0).
holds(p8,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
