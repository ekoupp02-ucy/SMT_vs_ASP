%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p2,t0,a0).
ptarc(p2,t0,a2).
ptarc(p2,t0,a3).
ptarc(p2,t0,a1).
ptarcb(p3,t2,a1,a3).
ptarc(p3,t5,a3).
ptarc(p4,t1,a1).
ptarc(p4,t7,a3).
ptarc(p5,t3,a3).
ptarc(p6,t4,a3).
ptarc(p7,t6,a3).
tparc(t0,p4,a3).
tparcb(t0,p1,a0,a2).
tparc(t0,p8,a1).
tparc(t1,p3,a1).
tparc(t1,p3,a3).
tparcb(t2,p5,a1,a3).
tparc(t3,p6,a3).
tparc(t4,p7,a3).
tparc(t5,p3,a3).
tparc(t6,p2,a3).
tparc(t7,p4,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a0,0).
holds(p2,a2,0).
holdsbonds(p3,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
