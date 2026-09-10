%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a7).
ptarc(p2,t6,a3).
ptarc(p3,t4,a1).
ptarc(p4,t8,a9).
ptarc(p5,t0,a9).
ptarc(p6,t1,a3).
ptarc(p7,t2,a1).
ptarc(p8,t7,a8).
ptarcb(p8,t7,a1,a3).
ptarc(p9,t3,a3).
tparc(t0,p4,a9).
tparc(t1,p2,a3).
tparc(t2,p3,a1).
tparc(t3,p1,a3).
tparc(t4,p8,a1).
tparc(t5,p6,a7).
tparc(t6,p7,a3).
tparc(t7,p5,a8).
tparcb(t7,p5,a1,a3).
tparc(t8,p9,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p4,a9,0).
holds(p8,a8,0).
holdsbonds(p8,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
