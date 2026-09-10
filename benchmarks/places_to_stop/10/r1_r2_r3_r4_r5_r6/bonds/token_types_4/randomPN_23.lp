%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a1).
ptarc(p2,t4,a1).
ptarc(p2,t5,a0).
ptarc(p3,t2,a0).
ptarc(p3,t9,a3).
ptarc(p4,t6,a1).
ptarc(p5,t0,a0).
ptarc(p6,t1,a1).
ptarc(p6,t8,a3).
ptarc(p6,t11,a2).
ptarcb(p7,t3,a1,a3).
ptarc(p8,t10,a0).
ptarc(p9,t6,a3).
tparc(t0,p3,a0).
tparc(t1,p8,a1).
tparc(t2,p1,a0).
tparcb(t3,p4,a1,a3).
tparc(t4,p5,a1).
tparc(t5,p8,a0).
tparcb(t6,p6,a1,a3).
tparc(t7,p7,a1).
tparc(t8,p8,a3).
tparc(t9,p3,a3).
tparc(t10,p2,a0).
tparc(t11,p6,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a0,0).
holds(p3,a3,0).
holds(p6,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
