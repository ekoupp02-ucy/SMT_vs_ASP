%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p0,t2,a4).
ptarc(p0,t5,a0).
ptarc(p2,t3,a3).
ptarc(p2,t4,a4).
ptarc(p2,t11,a0).
ptarc(p3,t7,a3).
ptarcb(p4,t12,a0,a4).
ptarc(p5,t10,a3).
ptarc(p6,t6,a1).
ptarc(p6,t9,a4).
ptarc(p7,t0,a1).
ptarcb(p7,t0,a0,a4).
ptarc(p9,t8,a4).
tparc(t0,p8,a1).
tparcb(t0,p8,a0,a4).
tparc(t1,p2,a3).
tparc(t2,p2,a4).
tparc(t3,p3,a3).
tparc(t4,p3,a4).
tparc(t5,p2,a0).
tparc(t6,p1,a1).
tparc(t7,p5,a3).
tparc(t8,p6,a4).
tparc(t9,p1,a4).
tparc(t10,p7,a3).
tparc(t11,p3,a0).
tparcb(t12,p9,a0,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p6,a1,0).
holdsbonds(p4,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
