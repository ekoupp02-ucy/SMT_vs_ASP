%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p2,t6,a3).
ptarc(p2,t9,a5).
ptarc(p3,t2,a7).
ptarc(p3,t5,a3).
ptarc(p4,t4,a3).
ptarc(p4,t8,a0).
ptarcb(p4,t8,a6,a7).
ptarc(p5,t3,a3).
ptarc(p7,t7,a3).
ptarc(p8,t10,a5).
ptarc(p9,t0,a2).
ptarc(p9,t0,a3).
ptarc(p9,t0,a1).
tparc(t0,p1,a3).
tparc(t0,p1,a1).
tparc(t0,p6,a2).
tparc(t1,p4,a3).
tparc(t2,p7,a7).
tparc(t3,p7,a3).
tparc(t4,p3,a3).
tparc(t5,p5,a3).
tparc(t6,p7,a3).
tparc(t7,p2,a3).
tparc(t8,p4,a0).
tparcb(t8,p4,a6,a7).
tparc(t9,p8,a5).
tparc(t10,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p2,a5,0).
holds(p4,a0,0).
holds(p9,a1,0).
holds(p9,a2,0).
holdsbonds(p4,a6,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
