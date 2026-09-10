%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a8).
ptarc(p0,t7,a7).
ptarc(p3,t1,a9).
ptarc(p3,t2,a5).
ptarc(p4,t9,a9).
ptarc(p5,t4,a7).
ptarc(p6,t5,a9).
ptarc(p7,t0,a1).
ptarcb(p7,t0,a5,a9).
ptarc(p7,t8,a8).
ptarc(p8,t3,a3).
ptarc(p9,t10,a8).
tparcb(t0,p1,a5,a9).
tparcb(t0,p1,a1,a5).
tparc(t1,p6,a9).
tparc(t2,p3,a5).
tparc(t3,p9,a3).
tparc(t4,p2,a7).
tparc(t5,p4,a9).
tparc(t6,p7,a8).
tparc(t7,p7,a7).
tparc(t8,p9,a8).
tparc(t9,p8,a9).
tparc(t10,p5,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p7,a1,0).
holds(p8,a3,0).
holdsbonds(p7,a5,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
