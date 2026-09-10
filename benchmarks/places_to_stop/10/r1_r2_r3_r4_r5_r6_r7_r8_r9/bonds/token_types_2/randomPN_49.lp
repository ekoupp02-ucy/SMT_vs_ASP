%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a0,a1).
ptarc(p0,t3,a1).
ptarc(p0,t3,a0).
ptarc(p0,t6,a1).
ptarc(p0,t6,a0).
ptarc(p0,t7,a1).
ptarc(p0,t8,a1).
ptarc(p3,t4,a1).
ptarc(p3,t10,a1).
ptarc(p4,t2,a0).
ptarc(p5,t5,a0).
ptarcb(p6,t0,a0,a1).
ptarc(p7,t9,a0).
ptarc(p7,t5,a1).
ptarc(p8,t11,a1).
ptarc(p9,t12,a0).
tparcb(t0,p1,a0,a1).
tparcb(t1,p1,a0,a1).
tparc(t2,p7,a0).
tparc(t3,p1,a0).
tparc(t3,p1,a1).
tparc(t4,p4,a1).
tparcb(t5,p2,a0,a1).
tparc(t6,p1,a1).
tparc(t6,p1,a0).
tparc(t7,p8,a1).
tparc(t8,p6,a1).
tparc(t9,p5,a0).
tparc(t10,p4,a1).
tparc(t11,p1,a1).
tparc(t12,p3,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
