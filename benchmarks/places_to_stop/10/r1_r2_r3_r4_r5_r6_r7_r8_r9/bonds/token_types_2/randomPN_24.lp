%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a0,a1).
ptarc(p2,t3,a1).
ptarc(p3,t2,a1).
ptarcb(p4,t0,a0,a1).
ptarc(p4,t7,a1).
ptarc(p5,t5,a1).
ptarc(p6,t4,a0).
ptarc(p7,t6,a1).
ptarc(p7,t6,a0).
ptarc(p8,t2,a0).
ptarc(p9,t1,a1).
tparcb(t0,p5,a0,a1).
tparcb(t1,p8,a0,a1).
tparc(t2,p7,a1).
tparc(t2,p7,a0).
tparc(t3,p4,a1).
tparc(t4,p1,a0).
tparc(t5,p5,a1).
tparcb(t6,p2,a0,a1).
tparc(t7,p1,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
