%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a6).
ptarc(p0,t4,a2).
ptarc(p2,t5,a6).
ptarc(p3,t1,a6).
ptarc(p3,t1,a1).
ptarc(p3,t1,a0).
ptarc(p3,t7,a3).
ptarc(p4,t8,a4).
ptarcb(p4,t8,a6,a7).
ptarc(p4,t10,a2).
ptarc(p5,t2,a4).
ptarc(p6,t6,a1).
ptarc(p7,t0,a5).
ptarc(p8,t9,a2).
ptarc(p9,t6,a6).
tparc(t0,p1,a5).
tparc(t1,p6,a1).
tparcb(t1,p9,a0,a6).
tparc(t2,p1,a4).
tparc(t3,p3,a6).
tparc(t4,p8,a2).
tparc(t5,p5,a6).
tparcb(t6,p2,a1,a6).
tparc(t7,p3,a3).
tparc(t8,p7,a4).
tparcb(t8,p7,a6,a7).
tparc(t9,p4,a2).
tparc(t10,p4,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p3,a0,0).
holds(p3,a1,0).
holds(p3,a3,0).
holds(p4,a4,0).
holds(p7,a5,0).
holdsbonds(p4,a6,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
