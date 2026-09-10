%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t9,a3).
ptarc(p2,t4,a1).
ptarc(p2,t7,a3).
ptarc(p2,t11,a3).
ptarc(p2,t14,a1).
ptarc(p3,t5,a1).
ptarc(p3,t6,a1).
ptarc(p3,t12,a1).
ptarc(p4,t0,a1).
ptarc(p5,t1,a3).
ptarc(p6,t10,a1).
ptarc(p6,t13,a1).
ptarcb(p6,t13,a0,a1).
ptarc(p7,t8,a1).
ptarc(p8,t2,a2).
ptarc(p9,t3,a1).
tparc(t0,p3,a1).
tparc(t1,p2,a3).
tparc(t2,p1,a2).
tparc(t3,p2,a1).
tparc(t4,p2,a1).
tparc(t5,p3,a1).
tparc(t6,p3,a1).
tparc(t7,p2,a3).
tparc(t8,p6,a1).
tparc(t9,p5,a3).
tparc(t10,p4,a1).
tparc(t11,p7,a3).
tparc(t12,p8,a1).
tparc(t13,p6,a1).
tparcb(t13,p6,a0,a1).
tparc(t14,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p8,a2,0).
holdsbonds(p6,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
