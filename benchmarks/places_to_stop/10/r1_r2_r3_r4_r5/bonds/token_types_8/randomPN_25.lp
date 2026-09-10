%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a7).
ptarc(p0,t10,a1).
ptarc(p2,t0,a3).
ptarc(p2,t4,a1).
ptarc(p2,t6,a7).
ptarc(p2,t7,a3).
ptarc(p3,t8,a7).
ptarc(p4,t9,a7).
ptarc(p5,t11,a7).
ptarc(p6,t5,a7).
ptarc(p7,t2,a4).
ptarc(p8,t1,a1).
ptarc(p9,t12,a7).
ptarcb(p9,t12,a4,a6).
tparc(t0,p1,a3).
tparc(t1,p9,a1).
tparc(t2,p9,a4).
tparc(t3,p3,a7).
tparc(t4,p1,a1).
tparc(t5,p2,a7).
tparc(t6,p1,a7).
tparc(t7,p1,a3).
tparc(t8,p5,a7).
tparc(t9,p6,a7).
tparc(t10,p7,a1).
tparc(t11,p8,a7).
tparc(t12,p4,a7).
tparcb(t12,p4,a4,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p2,a3,0).
holdsbonds(p9,a4,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
