%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a2).
ptarc(p2,t7,a0).
ptarc(p3,t2,a0).
ptarc(p4,t4,a2).
ptarc(p4,t6,a1).
ptarcb(p4,t6,a0,a1).
ptarc(p4,t11,a3).
ptarc(p5,t0,a0).
ptarc(p6,t1,a3).
ptarc(p6,t9,a2).
ptarc(p7,t8,a2).
ptarc(p8,t10,a0).
ptarc(p9,t5,a2).
tparc(t0,p3,a0).
tparc(t1,p1,a3).
tparc(t2,p2,a0).
tparc(t3,p4,a2).
tparc(t4,p3,a2).
tparc(t5,p3,a2).
tparc(t6,p5,a1).
tparcb(t6,p5,a0,a1).
tparc(t7,p8,a0).
tparc(t8,p1,a2).
tparc(t9,p7,a2).
tparc(t10,p6,a0).
tparc(t11,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p4,a3,0).
holdsbonds(p4,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
