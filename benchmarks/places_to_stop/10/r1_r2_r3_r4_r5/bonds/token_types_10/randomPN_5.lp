%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a3).
ptarc(p3,t7,a7).
ptarc(p4,t0,a4).
ptarcb(p4,t0,a2,a9).
ptarc(p4,t5,a7).
ptarc(p4,t5,a4).
ptarc(p4,t5,a1).
ptarc(p5,t6,a3).
ptarc(p6,t4,a7).
ptarc(p7,t8,a3).
ptarc(p8,t1,a9).
ptarc(p9,t2,a7).
tparc(t0,p1,a4).
tparcb(t0,p1,a2,a9).
tparc(t1,p2,a9).
tparc(t2,p6,a7).
tparc(t3,p5,a3).
tparc(t4,p4,a7).
tparc(t5,p1,a1).
tparcb(t5,p3,a4,a7).
tparc(t6,p7,a3).
tparc(t7,p8,a7).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p3,a7,0).
holds(p4,a1,0).
holds(p4,a4,0).
holdsbonds(p4,a2,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
