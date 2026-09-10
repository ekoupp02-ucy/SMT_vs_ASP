%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a3).
ptarc(p2,t0,a0).
ptarc(p2,t0,a3).
ptarc(p2,t0,a1).
ptarc(p2,t0,a2).
ptarc(p2,t2,a3).
ptarc(p2,t8,a1).
ptarc(p2,t8,a2).
ptarc(p2,t8,a3).
ptarc(p3,t9,a2).
ptarc(p5,t1,a2).
ptarc(p5,t4,a3).
ptarc(p6,t5,a3).
ptarcb(p7,t6,a1,a3).
ptarc(p8,t7,a0).
tparc(t0,p3,a2).
tparcb(t0,p4,a1,a3).
tparc(t0,p8,a0).
tparc(t1,p2,a2).
tparc(t2,p2,a3).
tparc(t3,p6,a3).
tparc(t4,p2,a3).
tparc(t5,p5,a3).
tparcb(t6,p1,a1,a3).
tparc(t7,p7,a0).
tparc(t8,p2,a2).
tparc(t8,p2,a1).
tparc(t8,p9,a3).
tparc(t9,p3,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p2,a0,0).
holds(p2,a1,0).
holds(p2,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
