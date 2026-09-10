%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a4).
ptarc(p0,t4,a2).
ptarc(p2,t9,a5).
ptarc(p3,t3,a5).
ptarc(p4,t1,a6).
ptarcb(p4,t1,a5,a7).
ptarc(p5,t10,a7).
ptarc(p6,t6,a1).
ptarc(p6,t8,a5).
ptarc(p7,t0,a7).
ptarc(p8,t7,a8).
ptarc(p9,t5,a1).
tparc(t0,p5,a7).
tparc(t1,p3,a6).
tparcb(t1,p3,a5,a7).
tparc(t2,p3,a4).
tparc(t3,p2,a5).
tparc(t4,p4,a2).
tparc(t5,p6,a1).
tparc(t6,p1,a1).
tparc(t7,p7,a8).
tparc(t8,p1,a5).
tparc(t9,p8,a5).
tparc(t10,p9,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a9,0).
holds(p4,a6,0).
holds(p6,a1,0).
holds(p8,a8,0).
holdsbonds(p4,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
