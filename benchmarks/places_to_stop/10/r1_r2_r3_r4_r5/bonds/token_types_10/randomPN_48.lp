%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p2,t5,a7).
ptarc(p2,t7,a0).
ptarc(p3,t6,a1).
ptarc(p5,t4,a4).
ptarc(p6,t3,a8).
ptarc(p6,t3,a2).
ptarc(p6,t3,a9).
ptarc(p7,t1,a1).
ptarcb(p8,t0,a0,a4).
ptarc(p9,t8,a1).
tparcb(t0,p1,a0,a4).
tparc(t1,p9,a1).
tparc(t2,p3,a1).
tparc(t3,p1,a9).
tparc(t3,p1,a2).
tparc(t3,p4,a8).
tparc(t4,p4,a4).
tparc(t5,p6,a7).
tparc(t6,p7,a1).
tparc(t7,p8,a0).
tparc(t8,p2,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a7,0).
holds(p6,a2,0).
holds(p6,a8,0).
holds(p6,a9,0).
holdsbonds(p8,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
