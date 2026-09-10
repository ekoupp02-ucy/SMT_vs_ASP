%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p0,t2,a2).
ptarc(p0,t8,a3).
ptarc(p0,t10,a6).
ptarc(p2,t0,a2).
ptarcb(p2,t0,a5,a6).
ptarc(p3,t5,a6).
ptarc(p4,t4,a4).
ptarc(p5,t7,a7).
ptarc(p5,t12,a5).
ptarc(p6,t6,a5).
ptarc(p7,t9,a6).
ptarc(p8,t11,a5).
ptarc(p9,t3,a6).
tparc(t0,p7,a2).
tparcb(t0,p7,a5,a6).
tparc(t1,p1,a4).
tparc(t2,p1,a2).
tparc(t3,p3,a6).
tparc(t4,p2,a4).
tparc(t5,p4,a6).
tparc(t6,p8,a5).
tparc(t7,p3,a7).
tparc(t8,p6,a3).
tparc(t9,p1,a6).
tparc(t10,p6,a6).
tparc(t11,p5,a5).
tparc(t12,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p5,a7,0).
holdsbonds(p2,a5,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
