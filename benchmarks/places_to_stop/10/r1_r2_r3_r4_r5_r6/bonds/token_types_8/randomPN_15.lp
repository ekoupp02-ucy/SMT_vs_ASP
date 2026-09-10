%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a6).
ptarc(p2,t1,a3).
ptarc(p2,t6,a5).
ptarc(p3,t9,a2).
ptarc(p4,t0,a5).
ptarcb(p4,t0,a1,a3).
ptarcb(p4,t4,a0,a4).
ptarc(p4,t8,a7).
ptarc(p4,t8,a5).
ptarc(p4,t8,a6).
ptarc(p5,t5,a2).
ptarc(p6,t3,a2).
ptarc(p7,t2,a3).
ptarc(p8,t10,a7).
ptarc(p9,t11,a6).
tparcb(t0,p1,a1,a3).
tparc(t0,p8,a5).
tparc(t1,p8,a3).
tparc(t2,p2,a3).
tparc(t3,p5,a2).
tparcb(t4,p1,a0,a4).
tparc(t5,p4,a2).
tparc(t6,p8,a5).
tparc(t7,p9,a6).
tparcb(t8,p8,a6,a7).
tparc(t8,p1,a5).
tparc(t9,p7,a2).
tparc(t10,p3,a7).
tparc(t11,p6,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a6,0).
holds(p2,a5,0).
holds(p3,a2,0).
holds(p4,a7,0).
holdsbonds(p4,a0,a4,0).
holdsbonds(p4,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
