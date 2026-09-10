%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t8,a1).
ptarc(p2,t5,a1).
ptarc(p2,t7,a0).
ptarc(p3,t6,a0).
ptarcb(p3,t6,a0,a1).
ptarc(p3,t11,a1).
ptarc(p4,t2,a0).
ptarc(p5,t4,a1).
ptarc(p6,t12,a1).
ptarc(p7,t9,a1).
ptarc(p7,t10,a0).
ptarc(p8,t0,a1).
ptarc(p9,t3,a1).
tparc(t0,p7,a1).
tparc(t1,p2,a0).
tparc(t2,p3,a0).
tparc(t3,p2,a1).
tparc(t4,p3,a1).
tparc(t5,p4,a1).
tparc(t6,p5,a0).
tparcb(t6,p5,a0,a1).
tparc(t7,p2,a0).
tparc(t8,p6,a1).
tparc(t9,p1,a1).
tparc(t10,p7,a0).
tparc(t11,p8,a1).
tparc(t12,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p3,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
