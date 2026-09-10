%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a7).
ptarc(p2,t1,a3).
ptarcb(p2,t1,a1,a7).
ptarc(p3,t2,a9).
ptarc(p3,t3,a0).
ptarc(p4,t4,a0).
ptarc(p6,t5,a7).
ptarc(p7,t6,a7).
ptarc(p8,t7,a9).
ptarc(p9,t8,a1).
tparc(t0,p4,a7).
tparc(t1,p6,a3).
tparcb(t1,p9,a1,a7).
tparc(t2,p8,a9).
tparc(t3,p4,a0).
tparc(t4,p3,a0).
tparc(t5,p7,a7).
tparc(t6,p5,a7).
tparc(t7,p2,a9).
tparc(t8,p1,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a3,0).
holds(p3,a0,0).
holds(p3,a9,0).
holdsbonds(p2,a1,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
