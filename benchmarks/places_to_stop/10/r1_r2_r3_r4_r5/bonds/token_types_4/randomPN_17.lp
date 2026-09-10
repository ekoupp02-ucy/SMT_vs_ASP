%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p0,t3,a1).
ptarcb(p0,t3,a1,a2).
ptarc(p0,t4,a2).
ptarc(p0,t12,a1).
ptarc(p2,t1,a0).
ptarc(p2,t6,a2).
ptarc(p2,t13,a1).
ptarc(p3,t7,a3).
ptarc(p4,t8,a3).
ptarc(p5,t0,a1).
ptarc(p6,t5,a1).
ptarc(p7,t10,a2).
ptarc(p8,t11,a2).
ptarc(p9,t9,a3).
tparc(t0,p1,a1).
tparc(t1,p1,a0).
tparc(t2,p2,a2).
tparc(t3,p7,a1).
tparcb(t3,p7,a1,a2).
tparc(t4,p7,a2).
tparc(t5,p1,a1).
tparc(t6,p1,a2).
tparc(t7,p4,a3).
tparc(t8,p5,a3).
tparc(t9,p6,a3).
tparc(t10,p8,a2).
tparc(t11,p3,a2).
tparc(t12,p2,a1).
tparc(t13,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a0,0).
holds(p3,a3,0).
holdsbonds(p0,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
