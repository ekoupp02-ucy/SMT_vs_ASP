%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a0).
ptarc(p0,t3,a3).
ptarc(p0,t4,a0).
ptarc(p0,t6,a1).
ptarc(p0,t12,a0).
ptarc(p2,t9,a1).
ptarc(p3,t2,a3).
ptarc(p4,t7,a0).
ptarc(p5,t8,a0).
ptarc(p6,t5,a3).
ptarc(p7,t10,a0).
ptarc(p8,t11,a3).
ptarcb(p8,t11,a0,a1).
ptarc(p9,t1,a2).
tparc(t0,p4,a0).
tparc(t1,p1,a2).
tparc(t2,p1,a3).
tparc(t3,p1,a3).
tparc(t4,p1,a0).
tparc(t5,p1,a3).
tparc(t6,p3,a1).
tparc(t7,p5,a0).
tparc(t8,p7,a0).
tparc(t9,p8,a1).
tparc(t10,p2,a0).
tparc(t11,p6,a3).
tparcb(t11,p6,a0,a1).
tparc(t12,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p9,a2,0).
holdsbonds(p8,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
