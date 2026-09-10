%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p0,t3,a0).
ptarc(p0,t3,a1).
ptarc(p2,t1,a0).
ptarc(p2,t8,a1).
ptarc(p3,t0,a0).
ptarc(p4,t4,a0).
ptarcb(p5,t5,a0,a1).
ptarc(p6,t4,a1).
ptarcb(p7,t6,a0,a1).
ptarc(p8,t7,a1).
tparc(t0,p5,a0).
tparc(t1,p1,a0).
tparc(t2,p5,a0).
tparc(t3,p7,a1).
tparc(t3,p7,a0).
tparcb(t4,p8,a0,a1).
tparcb(t5,p6,a0,a1).
tparcb(t6,p3,a0,a1).
tparc(t7,p2,a1).
tparc(t8,p1,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
