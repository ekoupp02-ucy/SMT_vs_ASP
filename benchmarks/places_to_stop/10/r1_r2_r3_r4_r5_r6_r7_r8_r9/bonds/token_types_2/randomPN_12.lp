%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t5,a1).
ptarcb(p2,t0,a0,a1).
ptarc(p4,t1,a1).
ptarc(p4,t7,a1).
ptarcb(p4,t9,a0,a1).
ptarc(p5,t2,a1).
ptarc(p5,t4,a0).
ptarc(p6,t3,a1).
ptarc(p7,t6,a1).
ptarc(p8,t8,a1).
ptarc(p9,t6,a0).
tparcb(t0,p7,a0,a1).
tparcb(t1,p2,a0,a1).
tparc(t2,p6,a1).
tparc(t3,p3,a1).
tparc(t4,p6,a0).
tparc(t5,p1,a1).
tparc(t6,p1,a0).
tparc(t6,p1,a1).
tparc(t7,p4,a1).
tparc(t8,p4,a1).
tparcb(t9,p4,a0,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
