%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a0).
ptarc(p0,t5,a9).
ptarc(p2,t8,a2).
ptarc(p3,t2,a2).
ptarc(p4,t0,a8).
ptarc(p5,t1,a2).
ptarc(p6,t6,a2).
ptarcb(p7,t7,a0,a9).
ptarc(p9,t4,a3).
tparc(t0,p7,a8).
tparc(t1,p3,a2).
tparc(t2,p6,a2).
tparc(t3,p3,a0).
tparc(t4,p4,a3).
tparc(t5,p5,a9).
tparc(t6,p2,a2).
tparcb(t7,p8,a0,a9).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a2,0).
holds(p4,a8,0).
holds(p9,a3,0).
holdsbonds(p7,a0,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
