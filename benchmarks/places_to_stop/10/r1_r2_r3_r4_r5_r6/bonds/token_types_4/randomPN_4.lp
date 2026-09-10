%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a0).
ptarc(p2,t3,a0).
ptarc(p2,t10,a3).
ptarc(p3,t2,a0).
ptarc(p3,t8,a1).
ptarc(p4,t5,a0).
ptarcb(p4,t5,a0,a1).
ptarc(p5,t0,a2).
ptarc(p5,t6,a0).
ptarc(p6,t1,a2).
ptarc(p7,t7,a0).
ptarc(p8,t9,a2).
ptarc(p9,t11,a3).
tparc(t0,p8,a2).
tparc(t1,p1,a2).
tparc(t2,p9,a0).
tparc(t3,p4,a0).
tparc(t4,p5,a0).
tparc(t5,p7,a0).
tparcb(t5,p7,a0,a1).
tparc(t6,p5,a0).
tparc(t7,p6,a0).
tparc(t8,p8,a1).
tparc(t9,p3,a2).
tparc(t10,p9,a3).
tparc(t11,p2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a3,0).
holds(p5,a2,0).
holdsbonds(p4,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
