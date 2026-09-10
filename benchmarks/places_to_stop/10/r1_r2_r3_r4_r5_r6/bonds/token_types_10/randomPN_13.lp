%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a5).
ptarc(p2,t2,a0).
ptarc(p2,t3,a8).
ptarc(p3,t1,a0).
ptarc(p4,t0,a2).
ptarc(p5,t5,a2).
ptarc(p6,t6,a8).
ptarc(p6,t6,a1).
ptarcb(p6,t6,a2,a7).
ptarc(p7,t7,a2).
ptarc(p9,t8,a1).
tparc(t0,p5,a2).
tparc(t1,p6,a0).
tparc(t2,p3,a0).
tparc(t3,p7,a8).
tparc(t4,p4,a5).
tparc(t5,p7,a2).
tparcb(t6,p9,a1,a7).
tparc(t6,p1,a8).
tparcb(t6,p1,a2,a7).
tparc(t7,p2,a2).
tparc(t8,p8,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a0,0).
holds(p2,a8,0).
holds(p6,a1,0).
holdsbonds(p6,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
