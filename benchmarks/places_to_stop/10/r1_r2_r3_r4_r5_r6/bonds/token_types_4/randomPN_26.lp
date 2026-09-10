%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p0,t3,a1).
ptarc(p0,t9,a1).
ptarc(p2,t7,a3).
ptarc(p2,t12,a2).
ptarc(p3,t1,a1).
ptarc(p3,t10,a0).
ptarc(p4,t5,a1).
ptarc(p5,t8,a3).
ptarc(p6,t0,a1).
ptarc(p7,t4,a2).
ptarc(p8,t11,a2).
ptarcb(p8,t11,a0,a2).
ptarc(p9,t6,a2).
tparc(t0,p1,a1).
tparc(t1,p8,a1).
tparc(t2,p8,a1).
tparc(t3,p4,a1).
tparc(t4,p8,a2).
tparc(t5,p3,a1).
tparc(t6,p8,a2).
tparc(t7,p5,a3).
tparc(t8,p6,a3).
tparc(t9,p8,a1).
tparc(t10,p7,a0).
tparc(t11,p2,a2).
tparcb(t11,p2,a0,a2).
tparc(t12,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a3,0).
holdsbonds(p8,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
