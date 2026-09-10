%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p0,t3,a2).
ptarc(p2,t5,a4).
ptarcb(p2,t5,a0,a4).
ptarc(p4,t4,a4).
ptarc(p4,t7,a4).
ptarc(p4,t8,a5).
ptarc(p4,t9,a3).
ptarc(p5,t1,a4).
ptarc(p5,t1,a3).
ptarc(p5,t1,a5).
ptarc(p6,t0,a1).
ptarc(p7,t6,a4).
ptarc(p8,t10,a2).
ptarc(p9,t11,a4).
tparc(t0,p2,a1).
tparcb(t1,p3,a3,a5).
tparc(t1,p1,a4).
tparc(t2,p8,a1).
tparc(t3,p8,a2).
tparc(t4,p2,a4).
tparc(t5,p5,a4).
tparcb(t5,p5,a0,a4).
tparc(t6,p9,a4).
tparc(t7,p2,a4).
tparc(t8,p7,a5).
tparc(t9,p7,a3).
tparc(t10,p4,a2).
tparc(t11,p6,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p4,a3,0).
holds(p4,a5,0).
holdsbonds(p2,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
