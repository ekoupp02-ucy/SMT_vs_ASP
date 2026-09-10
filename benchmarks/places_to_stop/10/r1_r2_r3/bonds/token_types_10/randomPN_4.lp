%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a8).
ptarc(p2,t8,a0).
ptarc(p3,t2,a2).
ptarcb(p3,t2,a0,a9).
ptarc(p4,t0,a8).
ptarc(p5,t4,a8).
ptarc(p6,t6,a8).
ptarc(p7,t5,a5).
ptarc(p8,t7,a8).
ptarc(p9,t1,a1).
tparc(t0,p5,a8).
tparc(t1,p1,a1).
tparc(t2,p2,a2).
tparcb(t2,p2,a0,a9).
tparc(t3,p6,a8).
tparc(t4,p8,a8).
tparc(t5,p4,a5).
tparc(t6,p7,a8).
tparc(t7,p3,a8).
tparc(t8,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p3,a2,0).
holds(p7,a5,0).
holds(p9,a1,0).
holdsbonds(p3,a0,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
