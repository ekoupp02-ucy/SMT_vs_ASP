%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a5).
ptarc(p2,t0,a6).
ptarc(p2,t4,a4).
ptarc(p2,t10,a1).
ptarc(p3,t2,a4).
ptarc(p4,t1,a1).
ptarc(p5,t5,a1).
ptarc(p6,t7,a6).
ptarc(p7,t6,a3).
ptarc(p8,t8,a1).
ptarc(p9,t9,a4).
ptarcb(p9,t9,a3,a9).
tparc(t0,p6,a6).
tparc(t1,p5,a1).
tparc(t2,p1,a4).
tparc(t3,p4,a5).
tparc(t4,p6,a4).
tparc(t5,p8,a1).
tparc(t6,p3,a3).
tparc(t7,p7,a6).
tparc(t8,p2,a1).
tparc(t9,p6,a4).
tparcb(t9,p6,a3,a9).
tparc(t10,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a1,0).
holds(p2,a4,0).
holds(p2,a6,0).
holdsbonds(p9,a3,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
