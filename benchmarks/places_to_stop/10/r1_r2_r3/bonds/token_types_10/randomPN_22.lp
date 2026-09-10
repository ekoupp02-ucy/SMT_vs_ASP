%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p2,t1,a4).
ptarc(p3,t7,a0).
ptarc(p4,t4,a2).
ptarc(p5,t3,a9).
ptarc(p6,t5,a4).
ptarc(p7,t6,a7).
ptarcb(p7,t6,a0,a8).
ptarc(p8,t0,a8).
ptarc(p9,t8,a8).
tparc(t0,p9,a8).
tparc(t1,p6,a4).
tparc(t2,p7,a0).
tparc(t3,p2,a9).
tparc(t4,p5,a2).
tparc(t5,p1,a4).
tparc(t6,p3,a7).
tparcb(t6,p3,a0,a8).
tparc(t7,p8,a0).
tparc(t8,p4,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a4,0).
holds(p4,a2,0).
holds(p5,a9,0).
holds(p7,a7,0).
holdsbonds(p7,a0,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
