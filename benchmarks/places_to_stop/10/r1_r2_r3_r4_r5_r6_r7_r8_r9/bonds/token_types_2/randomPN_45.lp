%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p0,t2,a0).
ptarc(p0,t5,a1).
ptarc(p0,t9,a1).
ptarc(p3,t1,a1).
ptarc(p3,t1,a0).
ptarc(p3,t4,a0).
ptarcb(p3,t0,a0,a1).
ptarc(p3,t6,a0).
ptarcb(p6,t8,a0,a1).
ptarc(p7,t3,a1).
ptarc(p7,t3,a0).
ptarc(p8,t7,a1).
ptarc(p9,t10,a1).
tparcb(t0,p2,a0,a1).
tparc(t1,p1,a1).
tparc(t1,p4,a0).
tparcb(t2,p3,a0,a1).
tparc(t3,p1,a1).
tparc(t3,p2,a0).
tparc(t4,p3,a0).
tparc(t5,p6,a1).
tparc(t6,p7,a0).
tparc(t7,p3,a1).
tparcb(t8,p8,a0,a1).
tparc(t9,p6,a1).
tparc(t10,p2,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
