%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p2,t4,a1).
ptarc(p3,t9,a0).
ptarc(p4,t3,a0).
ptarc(p4,t3,a1).
ptarc(p5,t0,a0).
ptarc(p5,t8,a1).
ptarc(p6,t6,a1).
ptarc(p7,t5,a1).
ptarc(p8,t7,a1).
ptarc(p9,t1,a1).
tparc(t0,p1,a0).
tparc(t1,p8,a1).
tparc(t2,p3,a0).
tparc(t3,p2,a0).
tparc(t3,p2,a1).
tparc(t4,p5,a1).
tparc(t5,p4,a1).
tparc(t6,p7,a1).
tparc(t7,p6,a1).
tparc(t8,p5,a1).
tparc(t9,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p2,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
