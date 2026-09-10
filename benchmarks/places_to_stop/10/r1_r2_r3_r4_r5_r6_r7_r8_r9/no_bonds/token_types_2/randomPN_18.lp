%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p0,t7,a1).
ptarc(p2,t0,a1).
ptarc(p2,t5,a0).
ptarc(p2,t8,a1).
ptarc(p3,t2,a1).
ptarc(p3,t4,a1).
ptarc(p3,t11,a1).
ptarc(p4,t3,a1).
ptarc(p5,t6,a1).
ptarc(p6,t9,a1).
ptarc(p7,t10,a1).
ptarc(p8,t7,a0).
ptarc(p9,t7,a1).
tparc(t0,p1,a1).
tparc(t1,p6,a1).
tparc(t2,p7,a1).
tparc(t3,p3,a1).
tparc(t4,p3,a1).
tparc(t5,p1,a0).
tparc(t6,p2,a1).
tparc(t7,p8,a0).
tparc(t7,p9,a1).
tparc(t8,p1,a1).
tparc(t9,p4,a1).
tparc(t10,p5,a1).
tparc(t11,p7,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a0,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
