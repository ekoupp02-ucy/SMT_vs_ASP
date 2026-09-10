%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a4).
ptarc(p0,t3,a6).
ptarc(p2,t4,a3).
ptarc(p2,t4,a6).
ptarcb(p2,t4,a0,a2).
ptarc(p3,t1,a4).
ptarc(p4,t0,a2).
ptarc(p5,t8,a4).
ptarc(p6,t6,a7).
ptarc(p7,t7,a0).
ptarc(p8,t5,a1).
ptarc(p9,t0,a0).
tparc(t0,p7,a0).
tparc(t0,p7,a2).
tparc(t1,p5,a4).
tparc(t2,p5,a4).
tparc(t3,p3,a6).
tparc(t4,p4,a6).
tparcb(t4,p4,a0,a2).
tparc(t4,p9,a3).
tparc(t5,p2,a1).
tparc(t6,p1,a7).
tparc(t7,p6,a0).
tparc(t8,p8,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a3,0).
holds(p6,a7,0).
holds(p8,a1,0).
holdsbonds(p2,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
