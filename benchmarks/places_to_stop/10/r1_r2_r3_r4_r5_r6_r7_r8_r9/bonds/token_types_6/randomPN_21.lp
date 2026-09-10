%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a4).
ptarc(p0,t1,a1).
ptarc(p0,t5,a5).
ptarc(p0,t5,a3).
ptarc(p0,t5,a1).
ptarc(p2,t3,a1).
ptarc(p2,t7,a0).
ptarc(p2,t11,a0).
ptarc(p3,t4,a0).
ptarc(p4,t12,a1).
ptarc(p5,t2,a1).
ptarc(p5,t9,a0).
ptarc(p6,t8,a1).
ptarcb(p7,t6,a0,a3).
ptarc(p8,t10,a4).
tparc(t0,p8,a4).
tparc(t1,p6,a1).
tparc(t2,p1,a1).
tparc(t3,p1,a1).
tparc(t4,p2,a0).
tparcb(t5,p7,a3,a5).
tparc(t5,p4,a1).
tparcb(t6,p1,a0,a3).
tparc(t7,p5,a0).
tparc(t8,p3,a1).
tparc(t9,p2,a0).
tparc(t10,p1,a4).
tparc(t11,p2,a0).
tparc(t12,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holdsbonds(p7,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
