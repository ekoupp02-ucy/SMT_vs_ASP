%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t4,a3).
ptarc(p3,t3,a5).
ptarc(p4,t2,a9).
ptarc(p5,t0,a0).
ptarc(p6,t5,a7).
ptarc(p7,t6,a9).
ptarc(p8,t7,a3).
ptarcb(p8,t7,a1,a4).
ptarc(p9,t8,a7).
tparc(t0,p1,a0).
tparc(t1,p3,a5).
tparc(t2,p7,a9).
tparc(t3,p4,a5).
tparc(t4,p8,a3).
tparc(t5,p9,a7).
tparc(t6,p6,a9).
tparc(t7,p5,a3).
tparcb(t7,p5,a1,a4).
tparc(t8,p2,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a3,0).
holds(p4,a9,0).
holds(p5,a0,0).
holds(p6,a7,0).
holdsbonds(p8,a1,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
