%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarcb(p2,t0,a1,a2).
ptarc(p2,t3,a2).
ptarc(p2,t6,a2).
ptarc(p3,t8,a2).
ptarc(p4,t4,a2).
ptarc(p5,t7,a2).
ptarc(p6,t5,a1).
ptarc(p7,t2,a1).
ptarc(p8,t9,a2).
ptarc(p9,t9,a1).
tparcb(t0,p8,a1,a2).
tparc(t1,p2,a2).
tparc(t2,p2,a1).
tparc(t3,p3,a2).
tparc(t4,p1,a2).
tparc(t5,p4,a1).
tparc(t6,p5,a2).
tparc(t7,p6,a2).
tparc(t8,p7,a2).
tparcb(t9,p5,a1,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p2,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
