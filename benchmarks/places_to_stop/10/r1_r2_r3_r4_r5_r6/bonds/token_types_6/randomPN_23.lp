%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p0,t3,a4).
ptarc(p0,t6,a5).
ptarc(p0,t7,a0).
ptarc(p2,t5,a4).
ptarcb(p2,t5,a0,a3).
ptarc(p2,t9,a2).
ptarc(p3,t8,a3).
ptarc(p3,t11,a3).
ptarc(p4,t1,a2).
ptarc(p6,t4,a3).
ptarc(p7,t10,a1).
ptarc(p8,t0,a1).
ptarc(p8,t0,a0).
ptarc(p9,t12,a3).
tparc(t0,p1,a0).
tparc(t0,p7,a1).
tparc(t1,p2,a2).
tparc(t2,p2,a2).
tparc(t3,p2,a4).
tparc(t4,p2,a3).
tparc(t5,p3,a4).
tparcb(t5,p3,a0,a3).
tparc(t6,p2,a5).
tparc(t7,p4,a0).
tparc(t8,p3,a3).
tparc(t9,p6,a2).
tparc(t10,p5,a1).
tparc(t11,p9,a3).
tparc(t12,p8,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p7,a1,0).
holdsbonds(p2,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
