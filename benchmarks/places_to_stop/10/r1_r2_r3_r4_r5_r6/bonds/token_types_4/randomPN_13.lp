%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p2,t0,a0).
ptarc(p3,t0,a1).
ptarc(p3,t0,a2).
ptarc(p3,t0,a3).
ptarc(p3,t2,a1).
ptarc(p5,t3,a3).
ptarc(p6,t1,a0).
ptarcb(p6,t1,a2,a3).
ptarc(p8,t3,a2).
ptarc(p9,t4,a1).
tparc(t0,p1,a1).
tparc(t0,p5,a3).
tparc(t0,p7,a0).
tparc(t0,p8,a2).
tparc(t1,p2,a0).
tparcb(t1,p2,a2,a3).
tparc(t2,p3,a1).
tparcb(t3,p4,a2,a3).
tparc(t4,p6,a1).
tparc(t5,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a0,0).
holds(p3,a2,0).
holds(p3,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
