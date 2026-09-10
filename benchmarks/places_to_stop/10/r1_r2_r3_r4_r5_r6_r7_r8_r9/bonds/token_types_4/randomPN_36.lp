%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a2).
ptarc(p0,t5,a2).
ptarc(p0,t8,a2).
ptarc(p2,t2,a2).
ptarc(p2,t2,a0).
ptarc(p2,t2,a1).
ptarc(p2,t2,a3).
ptarc(p3,t3,a1).
ptarc(p4,t0,a0).
ptarcb(p4,t0,a2,a3).
ptarcb(p5,t3,a0,a2).
ptarc(p6,t6,a0).
ptarc(p8,t1,a0).
ptarc(p9,t7,a2).
tparcb(t0,p6,a2,a3).
tparcb(t0,p6,a0,a3).
tparc(t1,p1,a0).
tparcb(t2,p1,a0,a2).
tparc(t2,p7,a3).
tparc(t2,p7,a1).
tparc(t3,p2,a1).
tparcb(t3,p2,a0,a2).
tparc(t4,p4,a2).
tparc(t5,p4,a2).
tparc(t6,p3,a0).
tparc(t7,p8,a2).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a0,0).
holds(p2,a1,0).
holdsbonds(p4,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
