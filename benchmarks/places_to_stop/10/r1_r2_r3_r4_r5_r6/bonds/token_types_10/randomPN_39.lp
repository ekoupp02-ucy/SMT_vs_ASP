%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a8).
ptarc(p2,t3,a3).
ptarc(p2,t3,a9).
ptarc(p2,t6,a6).
ptarc(p2,t9,a5).
ptarc(p3,t7,a8).
ptarc(p4,t5,a2).
ptarc(p4,t5,a6).
ptarc(p5,t0,a1).
ptarc(p6,t1,a6).
ptarc(p7,t8,a1).
ptarc(p8,t2,a5).
ptarcb(p8,t2,a4,a7).
tparc(t0,p7,a1).
tparc(t1,p2,a6).
tparc(t2,p2,a5).
tparcb(t2,p2,a4,a7).
tparc(t3,p1,a3).
tparc(t3,p9,a9).
tparc(t4,p3,a8).
tparc(t5,p9,a2).
tparc(t5,p1,a6).
tparc(t6,p5,a6).
tparc(t7,p6,a8).
tparc(t8,p4,a1).
tparc(t9,p8,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a8,0).
holds(p2,a3,0).
holds(p2,a5,0).
holds(p2,a6,0).
holds(p2,a9,0).
holds(p4,a2,0).
holds(p5,a1,0).
holdsbonds(p8,a4,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
