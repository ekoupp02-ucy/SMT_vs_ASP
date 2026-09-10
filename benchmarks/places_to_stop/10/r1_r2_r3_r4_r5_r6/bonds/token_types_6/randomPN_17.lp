%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t2,a5).
ptarc(p2,t4,a5).
ptarc(p2,t11,a5).
ptarc(p3,t0,a5).
ptarc(p4,t7,a1).
ptarc(p4,t9,a5).
ptarc(p5,t6,a1).
ptarcb(p5,t6,a1,a2).
ptarc(p6,t8,a3).
ptarc(p6,t10,a4).
ptarc(p7,t12,a5).
ptarc(p8,t3,a3).
ptarc(p9,t5,a5).
tparc(t0,p4,a5).
tparc(t1,p2,a5).
tparc(t2,p2,a5).
tparc(t3,p6,a3).
tparc(t4,p2,a5).
tparc(t5,p1,a5).
tparc(t6,p4,a1).
tparcb(t6,p4,a1,a2).
tparc(t7,p5,a1).
tparc(t8,p3,a3).
tparc(t9,p7,a5).
tparc(t10,p6,a4).
tparc(t11,p8,a5).
tparc(t12,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a5,0).
holds(p6,a3,0).
holds(p6,a4,0).
holdsbonds(p5,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
