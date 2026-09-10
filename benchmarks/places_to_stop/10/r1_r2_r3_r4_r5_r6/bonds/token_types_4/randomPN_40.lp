%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a2).
ptarc(p0,t9,a2).
ptarc(p2,t0,a3).
ptarc(p2,t0,a0).
ptarc(p2,t0,a2).
ptarc(p2,t0,a1).
ptarc(p3,t2,a3).
ptarc(p3,t4,a0).
ptarc(p3,t8,a0).
ptarc(p4,t5,a2).
ptarc(p5,t10,a2).
ptarc(p6,t6,a3).
ptarc(p7,t3,a2).
ptarcb(p7,t3,a1,a3).
ptarc(p9,t1,a3).
tparc(t0,p1,a1).
tparc(t0,p1,a3).
tparc(t0,p8,a0).
tparc(t0,p8,a2).
tparc(t1,p3,a3).
tparc(t2,p6,a3).
tparc(t3,p4,a2).
tparcb(t3,p4,a1,a3).
tparc(t4,p6,a0).
tparc(t5,p5,a2).
tparc(t6,p2,a3).
tparc(t7,p7,a2).
tparc(t8,p6,a0).
tparc(t9,p7,a2).
tparc(t10,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a0,0).
holdsbonds(p7,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
