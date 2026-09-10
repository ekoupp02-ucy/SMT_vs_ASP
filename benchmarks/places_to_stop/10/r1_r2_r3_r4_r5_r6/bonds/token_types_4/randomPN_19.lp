%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p0,t5,a3).
ptarc(p0,t5,a0).
ptarc(p0,t7,a0).
ptarc(p2,t0,a3).
ptarcb(p2,t0,a0,a2).
ptarc(p2,t2,a1).
ptarc(p2,t2,a2).
ptarc(p2,t2,a3).
ptarc(p2,t2,a0).
ptarc(p4,t3,a3).
ptarc(p5,t4,a3).
ptarc(p7,t4,a0).
ptarc(p8,t6,a2).
ptarc(p9,t1,a0).
ptarc(p9,t1,a2).
ptarc(p9,t1,a3).
tparc(t0,p6,a3).
tparcb(t0,p8,a0,a2).
tparcb(t1,p7,a0,a2).
tparc(t1,p5,a3).
tparcb(t2,p4,a0,a3).
tparc(t2,p6,a2).
tparc(t2,p1,a1).
tparc(t3,p3,a3).
tparcb(t4,p2,a0,a3).
tparcb(t5,p7,a1,a3).
tparc(t5,p5,a0).
tparc(t6,p1,a2).
tparc(t7,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p2,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
