%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a8).
ptarc(p0,t4,a2).
ptarc(p0,t10,a8).
ptarc(p2,t1,a3).
ptarcb(p2,t1,a3,a7).
ptarc(p3,t3,a9).
ptarc(p4,t5,a9).
ptarc(p5,t6,a4).
ptarc(p6,t7,a9).
ptarc(p7,t9,a8).
ptarc(p8,t8,a9).
ptarc(p9,t0,a4).
tparc(t0,p1,a4).
tparc(t1,p1,a3).
tparcb(t1,p1,a3,a7).
tparc(t2,p7,a8).
tparc(t3,p6,a9).
tparc(t4,p1,a2).
tparc(t5,p3,a9).
tparc(t6,p2,a4).
tparc(t7,p5,a9).
tparc(t8,p4,a9).
tparc(t9,p8,a8).
tparc(t10,p9,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p3,a9,0).
holds(p5,a4,0).
holdsbonds(p2,a3,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
