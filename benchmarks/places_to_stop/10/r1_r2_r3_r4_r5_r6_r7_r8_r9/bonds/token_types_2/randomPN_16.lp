%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t3,a0).
ptarc(p0,t7,a0).
ptarc(p0,t11,a1).
ptarc(p2,t4,a0).
ptarc(p2,t9,a0).
ptarc(p3,t2,a1).
ptarcb(p4,t5,a0,a1).
ptarc(p5,t8,a1).
ptarc(p6,t0,a1).
ptarc(p7,t12,a1).
ptarc(p8,t6,a1).
ptarc(p9,t10,a1).
tparc(t0,p7,a1).
tparc(t1,p2,a0).
tparc(t2,p1,a1).
tparc(t3,p2,a0).
tparc(t4,p2,a0).
tparcb(t5,p1,a0,a1).
tparc(t6,p2,a1).
tparc(t7,p4,a0).
tparc(t8,p3,a1).
tparc(t9,p6,a0).
tparc(t10,p1,a1).
tparc(t11,p8,a1).
tparc(t12,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p4,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
