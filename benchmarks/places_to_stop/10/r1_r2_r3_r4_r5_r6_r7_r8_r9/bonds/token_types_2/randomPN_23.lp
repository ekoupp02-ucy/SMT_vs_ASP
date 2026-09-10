%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p0,t2,a1).
ptarc(p0,t3,a1).
ptarc(p0,t9,a0).
ptarc(p2,t8,a1).
ptarc(p4,t4,a1).
ptarc(p4,t7,a0).
ptarc(p5,t5,a0).
ptarc(p6,t6,a0).
ptarcb(p7,t1,a0,a1).
ptarcb(p8,t0,a0,a1).
ptarc(p9,t10,a0).
tparcb(t0,p4,a0,a1).
tparcb(t1,p4,a0,a1).
tparcb(t2,p1,a0,a1).
tparc(t3,p2,a1).
tparc(t4,p3,a1).
tparc(t5,p1,a0).
tparc(t6,p5,a0).
tparc(t7,p3,a0).
tparc(t8,p7,a1).
tparc(t9,p9,a0).
tparc(t10,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
