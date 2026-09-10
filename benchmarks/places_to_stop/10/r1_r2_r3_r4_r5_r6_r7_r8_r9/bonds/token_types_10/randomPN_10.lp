%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p0,t9,a4).
ptarc(p2,t2,a7).
ptarc(p2,t8,a7).
ptarcb(p2,t8,a1,a9).
ptarc(p3,t1,a4).
ptarc(p4,t4,a4).
ptarc(p5,t5,a4).
ptarc(p6,t6,a9).
ptarc(p6,t7,a1).
ptarc(p7,t2,a2).
ptarc(p8,t0,a1).
ptarc(p9,t0,a9).
tparcb(t0,p6,a1,a9).
tparc(t1,p4,a4).
tparc(t2,p7,a2).
tparc(t2,p1,a7).
tparc(t3,p5,a4).
tparc(t4,p2,a4).
tparc(t5,p3,a4).
tparc(t6,p1,a9).
tparc(t7,p6,a1).
tparc(t8,p9,a7).
tparcb(t8,p8,a1,a9).
tparc(t9,p1,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a1,0).
holds(p2,a7,0).
holds(p2,a9,0).
holds(p7,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
