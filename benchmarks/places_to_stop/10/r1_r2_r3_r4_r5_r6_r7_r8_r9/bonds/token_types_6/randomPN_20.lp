%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a4).
ptarc(p0,t10,a4).
ptarc(p2,t1,a0).
ptarc(p3,t2,a0).
ptarc(p4,t4,a3).
ptarc(p4,t6,a2).
ptarc(p4,t11,a5).
ptarc(p5,t5,a4).
ptarc(p6,t7,a5).
ptarc(p7,t0,a1).
ptarcb(p7,t0,a4,a5).
ptarc(p8,t9,a3).
ptarc(p9,t3,a4).
tparc(t0,p5,a1).
tparcb(t0,p6,a4,a5).
tparc(t1,p5,a0).
tparc(t2,p2,a0).
tparc(t3,p1,a4).
tparc(t4,p6,a3).
tparc(t5,p3,a4).
tparc(t6,p1,a2).
tparc(t7,p4,a5).
tparc(t8,p7,a4).
tparc(t9,p7,a3).
tparc(t10,p8,a4).
tparc(t11,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a0,0).
holds(p4,a2,0).
holds(p4,a3,0).
holds(p7,a1,0).
holdsbonds(p7,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
