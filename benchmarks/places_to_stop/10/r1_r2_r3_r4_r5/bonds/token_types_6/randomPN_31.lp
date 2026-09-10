%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p0,t7,a2).
ptarc(p2,t0,a3).
ptarc(p2,t8,a0).
ptarcb(p2,t8,a1,a4).
ptarc(p3,t3,a5).
ptarc(p4,t4,a1).
ptarc(p4,t4,a5).
ptarc(p4,t4,a2).
ptarc(p5,t5,a1).
ptarc(p6,t1,a0).
ptarc(p6,t9,a3).
ptarc(p7,t6,a3).
ptarc(p8,t10,a5).
ptarc(p9,t10,a2).
tparc(t0,p4,a3).
tparc(t1,p1,a0).
tparc(t2,p5,a1).
tparc(t3,p1,a5).
tparc(t4,p8,a5).
tparc(t4,p9,a1).
tparc(t4,p9,a2).
tparc(t5,p2,a1).
tparc(t6,p6,a3).
tparc(t7,p7,a2).
tparc(t8,p4,a0).
tparcb(t8,p4,a1,a4).
tparc(t9,p1,a3).
tparcb(t10,p3,a2,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a0,0).
holds(p2,a3,0).
holds(p3,a5,0).
holdsbonds(p2,a1,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
