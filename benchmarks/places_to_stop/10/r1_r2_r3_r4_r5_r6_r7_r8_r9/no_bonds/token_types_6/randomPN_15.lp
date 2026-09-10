%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a2).
ptarc(p0,t3,a0).
ptarc(p2,t0,a5).
ptarc(p2,t5,a5).
ptarc(p3,t7,a0).
ptarc(p4,t4,a2).
ptarc(p5,t0,a2).
ptarc(p5,t5,a1).
ptarc(p6,t1,a0).
ptarc(p7,t6,a0).
ptarc(p8,t4,a0).
ptarc(p9,t2,a0).
tparc(t0,p1,a2).
tparc(t0,p8,a5).
tparc(t1,p3,a0).
tparc(t2,p2,a0).
tparc(t3,p4,a2).
tparc(t3,p7,a0).
tparc(t4,p6,a2).
tparc(t4,p6,a0).
tparc(t5,p1,a5).
tparc(t5,p1,a1).
tparc(t6,p5,a0).
tparc(t7,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p2,a5,0).
holds(p5,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
