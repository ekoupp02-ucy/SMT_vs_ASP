%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p3,t4,a2).
ptarc(p4,t1,a2).
ptarc(p4,t1,a3).
ptarc(p5,t5,a1).
ptarc(p6,t3,a1).
ptarc(p7,t0,a0).
ptarc(p7,t0,a1).
ptarcb(p7,t0,a2,a3).
ptarc(p9,t4,a3).
tparc(t0,p2,a1).
tparc(t0,p1,a0).
tparcb(t0,p1,a2,a3).
tparc(t1,p3,a2).
tparc(t1,p9,a3).
tparc(t2,p6,a1).
tparc(t3,p4,a1).
tparcb(t4,p7,a2,a3).
tparc(t5,p5,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p3,a2,0).
holds(p4,a3,0).
holds(p7,a0,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
