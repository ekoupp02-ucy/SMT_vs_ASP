%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t2,a0,a1).
ptarc(p0,t3,a0).
ptarc(p0,t3,a1).
ptarcb(p0,t5,a0,a1).
ptarc(p2,t0,a1).
ptarc(p2,t0,a0).
ptarc(p3,t4,a0).
ptarc(p4,t6,a0).
ptarc(p5,t4,a1).
ptarc(p6,t7,a1).
ptarcb(p7,t1,a0,a1).
ptarc(p9,t1,a0).
tparc(t0,p1,a1).
tparc(t0,p7,a0).
tparcb(t1,p1,a0,a1).
tparcb(t2,p1,a0,a1).
tparc(t3,p3,a0).
tparc(t3,p6,a1).
tparcb(t4,p4,a0,a1).
tparcb(t5,p6,a0,a1).
tparc(t6,p2,a0).
tparc(t7,p5,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
