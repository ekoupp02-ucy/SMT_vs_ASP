%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p0,t5,a2).
ptarc(p2,t6,a1).
ptarc(p3,t2,a2).
ptarc(p3,t3,a3).
ptarc(p3,t7,a2).
ptarc(p4,t4,a1).
ptarc(p5,t0,a4).
ptarc(p5,t0,a3).
ptarcb(p5,t0,a0,a5).
ptarc(p5,t8,a1).
ptarc(p6,t9,a0).
ptarc(p7,t10,a2).
ptarc(p7,t11,a1).
ptarc(p8,t9,a3).
ptarc(p9,t12,a3).
tparcb(t0,p6,a0,a5).
tparc(t0,p8,a4).
tparc(t0,p8,a3).
tparc(t1,p4,a1).
tparc(t2,p1,a2).
tparc(t3,p1,a3).
tparc(t4,p2,a1).
tparc(t5,p4,a2).
tparc(t6,p5,a1).
tparc(t7,p7,a2).
tparc(t8,p5,a1).
tparcb(t9,p9,a0,a3).
tparc(t10,p1,a2).
tparc(t11,p7,a1).
tparc(t12,p3,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p3,a3,0).
holds(p5,a4,0).
holdsbonds(p5,a0,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
