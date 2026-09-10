%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p2,t3,a5).
ptarc(p3,t8,a2).
ptarcb(p3,t8,a3,a5).
ptarc(p4,t6,a5).
ptarc(p5,t4,a5).
ptarc(p6,t5,a8).
ptarc(p7,t0,a8).
ptarc(p8,t7,a9).
ptarc(p9,t1,a9).
tparc(t0,p1,a8).
tparc(t1,p8,a9).
tparc(t2,p3,a3).
tparc(t3,p5,a5).
tparc(t4,p4,a5).
tparc(t5,p2,a8).
tparc(t6,p7,a5).
tparc(t7,p6,a9).
tparc(t8,p9,a2).
tparcb(t8,p9,a3,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p3,a2,0).
holds(p6,a8,0).
holds(p8,a9,0).
holdsbonds(p3,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
