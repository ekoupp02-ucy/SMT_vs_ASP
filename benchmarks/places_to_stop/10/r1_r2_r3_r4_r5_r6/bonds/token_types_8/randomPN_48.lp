%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a2).
ptarc(p3,t0,a2).
ptarcb(p3,t0,a1,a4).
ptarc(p4,t2,a1).
ptarc(p5,t7,a1).
ptarc(p6,t5,a2).
ptarc(p6,t8,a3).
ptarc(p7,t1,a4).
ptarc(p7,t6,a2).
ptarc(p8,t3,a7).
ptarc(p9,t9,a1).
tparc(t0,p1,a2).
tparcb(t0,p1,a1,a4).
tparc(t1,p3,a4).
tparc(t2,p5,a1).
tparc(t3,p2,a7).
tparc(t4,p6,a2).
tparc(t5,p7,a2).
tparc(t6,p7,a2).
tparc(t7,p8,a1).
tparc(t8,p6,a3).
tparc(t9,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p6,a3,0).
holds(p8,a7,0).
holdsbonds(p3,a1,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
