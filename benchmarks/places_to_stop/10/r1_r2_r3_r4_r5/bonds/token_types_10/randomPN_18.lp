%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t10,a6).
ptarc(p2,t7,a3).
ptarc(p2,t9,a8).
ptarc(p3,t2,a3).
ptarc(p4,t3,a4).
ptarc(p5,t4,a1).
ptarc(p5,t8,a6).
ptarc(p6,t5,a5).
ptarcb(p6,t5,a0,a6).
ptarc(p6,t6,a6).
ptarc(p7,t0,a6).
ptarc(p8,t1,a4).
ptarc(p9,t11,a6).
tparc(t0,p6,a6).
tparc(t1,p4,a4).
tparc(t2,p2,a3).
tparc(t3,p3,a4).
tparc(t4,p1,a1).
tparc(t5,p5,a5).
tparcb(t5,p5,a0,a6).
tparc(t6,p9,a6).
tparc(t7,p6,a3).
tparc(t8,p1,a6).
tparc(t9,p7,a8).
tparc(t10,p8,a6).
tparc(t11,p5,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a3,0).
holds(p2,a8,0).
holds(p4,a4,0).
holds(p5,a1,0).
holds(p6,a5,0).
holdsbonds(p6,a0,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
