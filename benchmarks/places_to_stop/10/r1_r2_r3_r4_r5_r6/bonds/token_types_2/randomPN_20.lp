%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p0,t13,a0).
ptarc(p2,t2,a1).
ptarc(p2,t5,a1).
ptarc(p2,t6,a1).
ptarcb(p2,t7,a0,a1).
ptarc(p2,t14,a1).
ptarc(p3,t3,a1).
ptarc(p3,t3,a0).
ptarc(p3,t12,a0).
ptarcb(p4,t4,a0,a1).
ptarc(p6,t8,a1).
ptarc(p6,t9,a1).
ptarc(p7,t10,a1).
ptarc(p8,t11,a1).
ptarcb(p9,t0,a0,a1).
tparcb(t0,p4,a0,a1).
tparc(t1,p8,a0).
tparc(t2,p8,a1).
tparc(t3,p4,a0).
tparc(t3,p7,a1).
tparcb(t4,p3,a0,a1).
tparc(t5,p8,a1).
tparc(t6,p8,a1).
tparcb(t7,p6,a0,a1).
tparc(t8,p6,a1).
tparc(t9,p6,a1).
tparc(t10,p5,a1).
tparc(t11,p2,a1).
tparc(t12,p3,a0).
tparc(t13,p8,a0).
tparc(t14,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
