%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p2,t0,a0).
ptarc(p2,t3,a1).
ptarc(p2,t4,a1).
ptarc(p2,t7,a1).
ptarc(p3,t2,a1).
ptarc(p4,t5,a1).
ptarc(p4,t9,a0).
ptarc(p5,t6,a1).
ptarcb(p5,t6,a0,a1).
ptarc(p6,t8,a0).
ptarc(p7,t10,a1).
ptarc(p8,t11,a0).
ptarc(p9,t12,a1).
tparc(t0,p8,a0).
tparc(t1,p4,a1).
tparc(t2,p2,a1).
tparc(t3,p9,a1).
tparc(t4,p2,a1).
tparc(t5,p5,a1).
tparc(t6,p7,a1).
tparcb(t6,p7,a0,a1).
tparc(t7,p2,a1).
tparc(t8,p4,a0).
tparc(t9,p6,a0).
tparc(t10,p3,a1).
tparc(t11,p1,a0).
tparc(t12,p1,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p5,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
