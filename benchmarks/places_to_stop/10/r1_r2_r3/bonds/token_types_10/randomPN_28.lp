%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a5).
ptarc(p2,t6,a2).
ptarc(p3,t2,a2).
ptarc(p4,t1,a2).
ptarc(p5,t4,a2).
ptarc(p6,t5,a1).
ptarc(p7,t0,a9).
ptarc(p8,t3,a0).
ptarcb(p8,t3,a2,a8).
ptarc(p9,t8,a9).
tparc(t0,p9,a9).
tparc(t1,p3,a2).
tparc(t2,p5,a2).
tparc(t3,p4,a0).
tparcb(t3,p4,a2,a8).
tparc(t4,p2,a2).
tparc(t5,p1,a1).
tparc(t6,p7,a2).
tparc(t7,p8,a5).
tparc(t8,p6,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p6,a1,0).
holds(p7,a9,0).
holds(p8,a0,0).
holdsbonds(p8,a2,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
