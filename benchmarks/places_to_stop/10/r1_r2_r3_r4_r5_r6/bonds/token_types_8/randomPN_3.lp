%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p0,t7,a2).
ptarc(p2,t0,a3).
ptarc(p2,t0,a5).
ptarcb(p2,t0,a1,a7).
ptarc(p2,t3,a0).
ptarc(p2,t4,a0).
ptarc(p3,t8,a3).
ptarc(p4,t5,a0).
ptarc(p4,t5,a4).
ptarc(p6,t6,a0).
ptarc(p7,t2,a0).
ptarc(p8,t9,a7).
ptarc(p8,t10,a1).
ptarc(p9,t11,a0).
tparcb(t0,p6,a3,a5).
tparcb(t0,p8,a1,a7).
tparc(t1,p3,a3).
tparc(t2,p2,a0).
tparc(t3,p2,a0).
tparc(t4,p4,a0).
tparc(t5,p1,a4).
tparc(t5,p6,a0).
tparc(t6,p9,a0).
tparc(t7,p3,a2).
tparc(t8,p7,a3).
tparc(t9,p1,a7).
tparc(t10,p8,a1).
tparc(t11,p5,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p2,a0,0).
holds(p2,a5,0).
holds(p4,a4,0).
holdsbonds(p2,a1,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
