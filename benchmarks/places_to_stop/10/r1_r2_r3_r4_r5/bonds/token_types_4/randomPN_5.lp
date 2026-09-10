%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a2).
ptarc(p3,t3,a0).
ptarc(p4,t2,a2).
ptarc(p4,t4,a2).
ptarc(p4,t5,a3).
ptarc(p5,t0,a2).
ptarc(p5,t0,a3).
ptarc(p5,t7,a0).
ptarc(p5,t7,a3).
ptarc(p5,t7,a2).
ptarc(p6,t3,a3).
ptarc(p7,t8,a2).
ptarc(p8,t1,a2).
ptarc(p8,t1,a1).
ptarcb(p8,t1,a0,a3).
ptarc(p9,t9,a0).
tparc(t0,p1,a3).
tparc(t0,p4,a2).
tparcb(t1,p3,a0,a3).
tparcb(t1,p3,a0,a1).
tparc(t1,p6,a2).
tparc(t2,p2,a2).
tparcb(t3,p9,a0,a3).
tparc(t4,p2,a2).
tparc(t5,p2,a3).
tparc(t6,p7,a2).
tparcb(t7,p1,a0,a3).
tparc(t7,p4,a2).
tparc(t8,p8,a2).
tparc(t9,p5,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p3,a0,0).
holds(p4,a3,0).
holds(p8,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
