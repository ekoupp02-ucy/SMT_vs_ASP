%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p2,t9,a4).
ptarc(p3,t6,a1).
ptarc(p3,t8,a3).
ptarc(p4,t0,a2).
ptarc(p4,t0,a3).
ptarcb(p4,t0,a0,a4).
ptarc(p4,t7,a2).
ptarc(p4,t7,a0).
ptarc(p4,t7,a5).
ptarc(p4,t7,a3).
ptarc(p5,t4,a1).
ptarc(p6,t5,a4).
ptarc(p7,t1,a4).
ptarc(p9,t3,a2).
tparc(t0,p8,a3).
tparc(t0,p8,a2).
tparcb(t0,p8,a0,a4).
tparc(t1,p6,a4).
tparc(t2,p5,a1).
tparc(t3,p4,a2).
tparc(t4,p3,a1).
tparc(t5,p2,a4).
tparc(t6,p7,a1).
tparcb(t7,p8,a2,a5).
tparc(t7,p1,a0).
tparc(t7,p1,a3).
tparc(t8,p7,a3).
tparc(t9,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p3,a3,0).
holds(p4,a2,0).
holds(p4,a5,0).
holdsbonds(p4,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
