%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a7).
ptarc(p2,t7,a8).
ptarc(p3,t0,a8).
ptarc(p4,t3,a8).
ptarc(p5,t5,a3).
ptarc(p6,t4,a5).
ptarc(p7,t8,a7).
ptarcb(p7,t8,a7,a9).
ptarc(p8,t1,a3).
ptarc(p9,t6,a7).
tparc(t0,p4,a8).
tparc(t1,p5,a3).
tparc(t2,p7,a7).
tparc(t3,p2,a8).
tparc(t4,p1,a5).
tparc(t5,p6,a3).
tparc(t6,p3,a7).
tparc(t7,p8,a8).
tparc(t8,p9,a7).
tparcb(t8,p9,a7,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p2,a8,0).
holds(p5,a3,0).
holds(p6,a5,0).
holdsbonds(p7,a7,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
