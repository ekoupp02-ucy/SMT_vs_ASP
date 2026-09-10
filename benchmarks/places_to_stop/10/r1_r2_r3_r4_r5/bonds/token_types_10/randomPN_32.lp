%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a0).
ptarc(p2,t1,a7).
ptarcb(p2,t1,a0,a8).
ptarc(p2,t2,a3).
ptarcb(p2,t2,a5,a8).
ptarc(p3,t3,a4).
ptarc(p4,t5,a1).
ptarc(p6,t0,a4).
ptarc(p7,t4,a1).
ptarc(p8,t6,a2).
ptarc(p9,t8,a3).
tparc(t0,p3,a4).
tparcb(t1,p5,a0,a8).
tparcb(t1,p5,a7,a8).
tparc(t2,p9,a3).
tparcb(t2,p9,a5,a8).
tparc(t3,p2,a4).
tparc(t4,p4,a1).
tparc(t5,p6,a1).
tparc(t6,p7,a2).
tparc(t7,p8,a0).
tparc(t8,p5,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a3,0).
holds(p2,a7,0).
holds(p3,a4,0).
holds(p4,a1,0).
holds(p8,a2,0).
holdsbonds(p2,a0,a8,0).
holdsbonds(p2,a5,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
