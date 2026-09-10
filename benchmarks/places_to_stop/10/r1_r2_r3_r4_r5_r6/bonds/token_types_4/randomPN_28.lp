%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p2,t4,a3).
ptarc(p2,t6,a3).
ptarcb(p2,t6,a0,a3).
ptarc(p2,t11,a3).
ptarc(p3,t7,a2).
ptarc(p4,t0,a3).
ptarc(p4,t0,a0).
ptarc(p4,t8,a3).
ptarc(p5,t1,a3).
ptarc(p6,t3,a3).
ptarc(p7,t9,a1).
ptarc(p8,t10,a0).
ptarc(p9,t2,a3).
tparc(t0,p8,a0).
tparc(t0,p1,a3).
tparc(t1,p2,a3).
tparc(t2,p2,a3).
tparc(t3,p2,a3).
tparc(t4,p4,a3).
tparc(t5,p7,a1).
tparc(t6,p6,a3).
tparcb(t6,p6,a0,a3).
tparc(t7,p8,a2).
tparc(t8,p4,a3).
tparc(t9,p5,a1).
tparc(t10,p3,a0).
tparc(t11,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p3,a2,0).
holdsbonds(p2,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
