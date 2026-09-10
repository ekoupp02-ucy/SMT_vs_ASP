%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a6).
ptarc(p0,t5,a2).
ptarc(p0,t6,a8).
ptarcb(p3,t0,a1,a8).
ptarc(p3,t2,a7).
ptarc(p4,t3,a8).
ptarc(p4,t3,a4).
ptarc(p4,t3,a1).
ptarc(p5,t4,a8).
ptarc(p6,t2,a8).
ptarc(p7,t7,a8).
ptarc(p8,t8,a8).
ptarc(p9,t9,a4).
tparcb(t0,p8,a1,a8).
tparc(t1,p7,a6).
tparc(t2,p1,a7).
tparc(t2,p5,a8).
tparc(t3,p6,a1).
tparcb(t3,p9,a4,a8).
tparc(t4,p2,a8).
tparc(t5,p7,a2).
tparc(t6,p7,a8).
tparc(t7,p4,a8).
tparc(t8,p1,a8).
tparc(t9,p3,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p3,a7,0).
holds(p4,a4,0).
holdsbonds(p3,a1,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
