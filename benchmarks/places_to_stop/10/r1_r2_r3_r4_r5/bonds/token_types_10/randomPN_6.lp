%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a8).
ptarc(p2,t6,a5).
ptarc(p2,t7,a5).
ptarc(p2,t9,a6).
ptarc(p3,t4,a8).
ptarc(p4,t3,a3).
ptarc(p4,t3,a2).
ptarc(p4,t3,a8).
ptarcb(p4,t5,a0,a2).
ptarc(p5,t1,a5).
ptarc(p7,t0,a3).
ptarc(p8,t8,a2).
ptarc(p9,t10,a3).
tparc(t0,p9,a3).
tparc(t1,p2,a5).
tparc(t2,p3,a8).
tparc(t3,p6,a3).
tparc(t3,p8,a2).
tparc(t3,p8,a8).
tparc(t4,p5,a8).
tparcb(t5,p1,a0,a2).
tparc(t6,p7,a5).
tparc(t7,p7,a5).
tparc(t8,p1,a2).
tparc(t9,p7,a6).
tparc(t10,p4,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a5,0).
holds(p2,a6,0).
holds(p4,a3,0).
holdsbonds(p4,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
