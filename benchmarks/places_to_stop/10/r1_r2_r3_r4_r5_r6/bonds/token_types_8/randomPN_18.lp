%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarcb(p0,t3,a5,a6).
ptarc(p2,t6,a0).
ptarc(p2,t8,a3).
ptarc(p2,t10,a0).
ptarc(p3,t0,a5).
ptarc(p3,t7,a0).
ptarc(p4,t4,a6).
ptarc(p5,t1,a1).
ptarc(p6,t2,a0).
ptarc(p6,t11,a3).
ptarc(p7,t5,a3).
ptarc(p8,t9,a1).
ptarc(p9,t12,a1).
tparc(t0,p1,a5).
tparc(t1,p8,a1).
tparc(t2,p3,a0).
tparc(t3,p4,a4).
tparcb(t3,p4,a5,a6).
tparc(t4,p5,a6).
tparc(t5,p6,a3).
tparc(t6,p2,a0).
tparc(t7,p3,a0).
tparc(t8,p7,a3).
tparc(t9,p9,a1).
tparc(t10,p2,a0).
tparc(t11,p3,a3).
tparc(t12,p2,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p2,a0,0).
holds(p2,a3,0).
holds(p5,a1,0).
holdsbonds(p0,a5,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
