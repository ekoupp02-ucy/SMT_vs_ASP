%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a0,a1).
ptarcb(p2,t0,a0,a1).
ptarc(p2,t2,a0).
ptarc(p2,t2,a1).
ptarc(p2,t4,a1).
ptarc(p2,t8,a1).
ptarc(p3,t3,a0).
ptarc(p3,t3,a1).
ptarc(p4,t5,a1).
ptarc(p5,t7,a1).
ptarcb(p5,t10,a0,a1).
ptarc(p6,t6,a1).
ptarc(p7,t9,a1).
ptarc(p9,t7,a0).
tparcb(t0,p1,a0,a1).
tparcb(t1,p9,a0,a1).
tparc(t2,p1,a1).
tparc(t2,p1,a0).
tparc(t3,p1,a1).
tparc(t3,p1,a0).
tparc(t4,p7,a1).
tparc(t5,p2,a1).
tparc(t6,p2,a1).
tparcb(t7,p4,a0,a1).
tparc(t8,p6,a1).
tparc(t9,p3,a1).
tparcb(t10,p4,a0,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
