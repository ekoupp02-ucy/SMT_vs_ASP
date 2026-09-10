%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p2,t3,a3).
ptarc(p2,t6,a1).
ptarc(p2,t11,a2).
ptarc(p3,t8,a3).
ptarc(p4,t5,a1).
ptarc(p5,t2,a3).
ptarc(p6,t7,a3).
ptarc(p7,t4,a3).
ptarc(p7,t9,a2).
ptarcb(p7,t9,a0,a2).
ptarc(p8,t10,a3).
ptarc(p9,t0,a3).
tparc(t0,p6,a3).
tparc(t1,p4,a1).
tparc(t2,p1,a3).
tparc(t3,p2,a3).
tparc(t4,p8,a3).
tparc(t5,p2,a1).
tparc(t6,p5,a1).
tparc(t7,p3,a3).
tparc(t8,p7,a3).
tparc(t9,p1,a2).
tparcb(t9,p1,a0,a2).
tparc(t10,p1,a3).
tparc(t11,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a3,0).
holdsbonds(p7,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
