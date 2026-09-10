%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a3).
ptarc(p0,t5,a3).
ptarc(p2,t0,a4).
ptarc(p2,t4,a4).
ptarc(p2,t4,a1).
ptarc(p2,t10,a3).
ptarcb(p2,t10,a1,a4).
ptarc(p3,t2,a2).
ptarc(p4,t1,a2).
ptarc(p4,t9,a3).
ptarc(p5,t8,a4).
ptarc(p6,t7,a4).
ptarc(p7,t6,a2).
ptarc(p7,t6,a4).
ptarc(p7,t6,a1).
ptarc(p8,t11,a4).
tparc(t0,p6,a4).
tparc(t1,p3,a2).
tparc(t2,p2,a2).
tparc(t3,p3,a3).
tparc(t4,p1,a1).
tparc(t4,p9,a4).
tparc(t5,p4,a3).
tparcb(t6,p9,a2,a4).
tparc(t6,p1,a1).
tparc(t7,p5,a4).
tparc(t8,p8,a4).
tparc(t9,p3,a3).
tparc(t10,p1,a3).
tparcb(t10,p1,a1,a4).
tparc(t11,p7,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p3,a2,0).
holdsbonds(p2,a1,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
