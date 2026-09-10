%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t9,a1).
ptarc(p2,t2,a0).
ptarc(p2,t4,a0).
ptarc(p2,t5,a0).
ptarc(p2,t8,a2).
ptarc(p3,t3,a2).
ptarc(p3,t7,a3).
ptarc(p4,t10,a0).
ptarc(p5,t6,a0).
ptarc(p6,t1,a0).
ptarc(p7,t0,a0).
ptarcb(p7,t0,a1,a2).
ptarc(p8,t11,a1).
ptarc(p9,t12,a0).
tparc(t0,p5,a0).
tparcb(t0,p5,a1,a2).
tparc(t1,p2,a0).
tparc(t2,p2,a0).
tparc(t3,p1,a2).
tparc(t4,p2,a0).
tparc(t5,p4,a0).
tparc(t6,p9,a0).
tparc(t7,p1,a3).
tparc(t8,p2,a2).
tparc(t9,p6,a1).
tparc(t10,p7,a0).
tparc(t11,p3,a1).
tparc(t12,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a0,0).
holds(p3,a3,0).
holdsbonds(p7,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
