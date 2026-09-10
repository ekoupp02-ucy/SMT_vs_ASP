%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a4).
ptarc(p2,t6,a0).
ptarc(p2,t9,a5).
ptarc(p2,t10,a2).
ptarcb(p2,t10,a4,a5).
ptarc(p3,t2,a0).
ptarc(p4,t3,a0).
ptarc(p5,t1,a0).
ptarc(p5,t8,a4).
ptarc(p6,t5,a4).
ptarc(p7,t0,a3).
ptarc(p7,t11,a0).
ptarc(p8,t7,a0).
ptarc(p9,t12,a0).
tparc(t0,p1,a3).
tparc(t1,p4,a0).
tparc(t2,p2,a0).
tparc(t3,p9,a0).
tparc(t4,p6,a4).
tparc(t5,p5,a4).
tparc(t6,p8,a0).
tparc(t7,p7,a0).
tparc(t8,p4,a4).
tparc(t9,p2,a5).
tparc(t10,p2,a2).
tparcb(t10,p2,a4,a5).
tparc(t11,p1,a0).
tparc(t12,p3,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a0,0).
holds(p2,a2,0).
holds(p7,a3,0).
holdsbonds(p2,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
