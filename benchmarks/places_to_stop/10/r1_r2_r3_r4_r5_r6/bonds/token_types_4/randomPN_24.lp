%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t2,a2).
ptarc(p2,t7,a0).
ptarc(p3,t6,a0).
ptarc(p4,t0,a0).
ptarc(p4,t0,a3).
ptarc(p4,t0,a1).
ptarc(p5,t4,a2).
ptarc(p6,t5,a0).
ptarc(p7,t3,a0).
ptarcb(p7,t3,a2,a3).
ptarc(p8,t8,a2).
ptarc(p9,t9,a0).
tparc(t0,p1,a1).
tparcb(t0,p9,a0,a3).
tparc(t1,p2,a2).
tparc(t2,p5,a2).
tparc(t3,p8,a0).
tparcb(t3,p8,a2,a3).
tparc(t4,p4,a2).
tparc(t5,p3,a0).
tparc(t6,p3,a0).
tparc(t7,p7,a0).
tparc(t8,p2,a2).
tparc(t9,p6,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a0,0).
holds(p4,a1,0).
holdsbonds(p7,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
