%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a0).
ptarc(p2,t2,a2).
ptarc(p2,t5,a3).
ptarc(p3,t3,a1).
ptarcb(p3,t3,a1,a2).
ptarc(p4,t1,a3).
ptarc(p4,t1,a0).
ptarc(p4,t1,a1).
ptarc(p5,t4,a0).
ptarc(p6,t0,a1).
ptarc(p6,t9,a0).
ptarc(p6,t10,a0).
ptarc(p7,t7,a1).
ptarc(p8,t2,a0).
ptarc(p9,t8,a5).
tparc(t0,p7,a1).
tparc(t1,p8,a0).
tparcb(t1,p1,a1,a3).
tparcb(t2,p5,a0,a2).
tparc(t3,p4,a1).
tparcb(t3,p4,a1,a2).
tparc(t4,p3,a0).
tparc(t5,p7,a3).
tparc(t6,p6,a0).
tparc(t7,p2,a1).
tparc(t8,p6,a5).
tparc(t9,p6,a0).
tparc(t10,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p2,a3,0).
holds(p9,a5,0).
holdsbonds(p3,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
