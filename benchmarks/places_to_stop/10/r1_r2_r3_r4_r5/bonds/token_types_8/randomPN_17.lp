%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p0,t2,a4).
ptarc(p0,t4,a0).
ptarc(p2,t5,a4).
ptarc(p3,t0,a0).
ptarc(p4,t3,a7).
ptarcb(p4,t3,a1,a2).
ptarc(p5,t7,a4).
ptarc(p6,t6,a5).
ptarc(p6,t9,a3).
ptarc(p7,t8,a2).
ptarc(p8,t10,a0).
ptarc(p9,t11,a4).
tparc(t0,p8,a0).
tparc(t1,p2,a4).
tparc(t2,p1,a4).
tparc(t3,p1,a7).
tparcb(t3,p1,a1,a2).
tparc(t4,p3,a0).
tparc(t5,p4,a4).
tparc(t6,p1,a5).
tparc(t7,p9,a4).
tparc(t8,p5,a2).
tparc(t9,p1,a3).
tparc(t10,p7,a0).
tparc(t11,p6,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p4,a7,0).
holds(p6,a3,0).
holds(p6,a5,0).
holdsbonds(p4,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
