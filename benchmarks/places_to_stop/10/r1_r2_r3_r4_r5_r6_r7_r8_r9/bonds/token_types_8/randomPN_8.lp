%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p2,t7,a3).
ptarc(p3,t3,a7).
ptarc(p4,t2,a2).
ptarc(p5,t6,a1).
ptarcb(p5,t6,a4,a5).
ptarc(p6,t1,a2).
ptarc(p7,t0,a0).
ptarc(p7,t8,a4).
ptarc(p7,t7,a4).
ptarc(p8,t4,a4).
ptarc(p9,t9,a2).
tparc(t0,p1,a0).
tparc(t1,p9,a2).
tparc(t2,p2,a2).
tparc(t3,p4,a7).
tparc(t4,p5,a4).
tparc(t5,p6,a1).
tparc(t6,p7,a1).
tparcb(t6,p7,a4,a5).
tparc(t7,p8,a3).
tparc(t7,p8,a4).
tparc(t8,p1,a4).
tparc(t9,p3,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a6,0).
holds(p2,a3,0).
holds(p3,a7,0).
holds(p4,a2,0).
holds(p7,a0,0).
holdsbonds(p5,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
