%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a2).
ptarc(p0,t8,a0).
ptarc(p0,t13,a1).
ptarc(p2,t2,a0).
ptarc(p2,t9,a3).
ptarc(p2,t11,a0).
ptarc(p3,t7,a0).
ptarc(p4,t4,a0).
ptarc(p5,t5,a2).
ptarc(p6,t1,a0).
ptarcb(p6,t1,a0,a3).
ptarc(p7,t0,a2).
ptarc(p8,t3,a3).
ptarc(p8,t12,a0).
ptarc(p9,t10,a0).
tparc(t0,p1,a2).
tparc(t1,p2,a0).
tparcb(t1,p2,a0,a3).
tparc(t2,p1,a0).
tparc(t3,p2,a3).
tparc(t4,p3,a0).
tparc(t5,p4,a2).
tparc(t6,p5,a2).
tparc(t7,p6,a0).
tparc(t8,p1,a0).
tparc(t9,p7,a3).
tparc(t10,p1,a0).
tparc(t11,p8,a0).
tparc(t12,p2,a0).
tparc(t13,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holdsbonds(p6,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
