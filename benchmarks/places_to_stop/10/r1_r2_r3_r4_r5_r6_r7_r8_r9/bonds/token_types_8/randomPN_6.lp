%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a5,a7).
ptarc(p0,t8,a6).
ptarc(p2,t12,a5).
ptarc(p3,t2,a4).
ptarc(p3,t6,a4).
ptarc(p4,t3,a5).
ptarc(p5,t0,a7).
ptarcb(p5,t0,a3,a6).
ptarc(p6,t5,a4).
ptarc(p7,t7,a3).
ptarc(p7,t9,a7).
ptarc(p7,t10,a4).
ptarc(p8,t8,a5).
ptarc(p8,t11,a0).
ptarc(p9,t4,a4).
tparcb(t0,p7,a3,a6).
tparc(t0,p1,a7).
tparcb(t1,p7,a5,a7).
tparc(t2,p6,a4).
tparc(t3,p2,a5).
tparc(t4,p5,a4).
tparc(t5,p4,a4).
tparc(t6,p7,a4).
tparc(t7,p3,a3).
tparcb(t8,p2,a5,a6).
tparc(t9,p7,a7).
tparc(t10,p3,a4).
tparc(t11,p8,a0).
tparc(t12,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p3,a4,0).
holds(p8,a0,0).
holdsbonds(p0,a5,a7,0).
holdsbonds(p5,a3,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
