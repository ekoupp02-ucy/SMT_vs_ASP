%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a5).
ptarc(p0,t6,a4).
ptarc(p0,t12,a0).
ptarc(p2,t0,a5).
ptarcb(p2,t0,a1,a5).
ptarc(p2,t8,a3).
ptarc(p3,t4,a5).
ptarc(p3,t9,a3).
ptarc(p4,t1,a1).
ptarc(p4,t10,a1).
ptarc(p5,t7,a3).
ptarc(p6,t5,a4).
ptarc(p7,t11,a1).
ptarc(p8,t3,a3).
ptarc(p9,t13,a0).
tparc(t0,p3,a5).
tparcb(t0,p3,a1,a5).
tparc(t1,p1,a1).
tparc(t2,p1,a5).
tparc(t3,p5,a3).
tparc(t4,p1,a5).
tparc(t5,p3,a4).
tparc(t6,p7,a4).
tparc(t7,p2,a3).
tparc(t8,p3,a3).
tparc(t9,p6,a3).
tparc(t10,p7,a1).
tparc(t11,p4,a1).
tparc(t12,p9,a0).
tparc(t13,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p2,a3,0).
holdsbonds(p2,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
