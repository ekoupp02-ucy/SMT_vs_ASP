%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a4).
ptarc(p2,t4,a2).
ptarcb(p2,t4,a5,a8).
ptarc(p3,t2,a5).
ptarc(p4,t3,a9).
ptarc(p5,t1,a8).
ptarc(p6,t0,a9).
ptarc(p7,t6,a8).
ptarc(p8,t7,a5).
ptarc(p9,t5,a5).
tparc(t0,p4,a9).
tparc(t1,p7,a8).
tparc(t2,p2,a5).
tparc(t3,p3,a9).
tparc(t4,p5,a2).
tparcb(t4,p5,a5,a8).
tparc(t5,p8,a5).
tparc(t6,p1,a8).
tparc(t7,p6,a5).
tparc(t8,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a2,0).
holds(p4,a9,0).
holdsbonds(p2,a5,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
