%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a4).
ptarc(p2,t2,a9).
ptarc(p3,t1,a2).
ptarc(p4,t4,a3).
ptarc(p5,t3,a3).
ptarc(p6,t7,a8).
ptarc(p7,t6,a7).
ptarcb(p7,t6,a4,a6).
ptarc(p8,t0,a3).
ptarc(p9,t8,a4).
tparc(t0,p4,a3).
tparc(t1,p1,a2).
tparc(t2,p3,a9).
tparc(t3,p2,a3).
tparc(t4,p5,a3).
tparc(t5,p7,a4).
tparc(t6,p9,a7).
tparcb(t6,p9,a4,a6).
tparc(t7,p8,a8).
tparc(t8,p6,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a5,0).
holds(p2,a9,0).
holds(p3,a2,0).
holds(p4,a3,0).
holds(p6,a8,0).
holds(p7,a7,0).
holdsbonds(p7,a4,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
