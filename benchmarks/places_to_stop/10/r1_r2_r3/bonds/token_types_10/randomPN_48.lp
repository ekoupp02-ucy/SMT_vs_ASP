%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p2,t4,a5).
ptarc(p3,t0,a0).
ptarc(p4,t6,a0).
ptarc(p5,t1,a3).
ptarc(p6,t5,a8).
ptarc(p7,t3,a8).
ptarcb(p7,t3,a0,a1).
ptarc(p8,t7,a1).
ptarc(p9,t8,a1).
tparc(t0,p4,a0).
tparc(t1,p1,a3).
tparc(t2,p8,a1).
tparc(t3,p6,a8).
tparcb(t3,p6,a0,a1).
tparc(t4,p5,a5).
tparc(t5,p2,a8).
tparc(t6,p7,a0).
tparc(t7,p9,a1).
tparc(t8,p3,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a5,0).
holds(p5,a3,0).
holds(p6,a8,0).
holdsbonds(p7,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
