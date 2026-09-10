%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t2,a0,a1).
ptarcb(p0,t11,a0,a1).
ptarc(p2,t3,a0).
ptarc(p2,t4,a1).
ptarc(p2,t8,a0).
ptarc(p2,t15,a0).
ptarcb(p3,t1,a0,a1).
ptarcb(p3,t6,a0,a1).
ptarc(p3,t12,a1).
ptarc(p4,t9,a1).
ptarc(p4,t13,a1).
ptarc(p5,t10,a1).
ptarc(p6,t14,a1).
ptarc(p7,t0,a0).
ptarc(p8,t5,a0).
ptarcb(p9,t7,a0,a1).
ptarc(p9,t12,a0).
tparc(t0,p1,a0).
tparcb(t1,p2,a0,a1).
tparcb(t2,p9,a0,a1).
tparc(t3,p2,a0).
tparc(t4,p2,a1).
tparc(t5,p5,a0).
tparcb(t6,p3,a0,a1).
tparcb(t7,p2,a0,a1).
tparc(t8,p2,a0).
tparc(t9,p5,a1).
tparc(t10,p4,a1).
tparcb(t11,p9,a0,a1).
tparc(t12,p9,a1).
tparc(t12,p3,a0).
tparc(t13,p6,a1).
tparc(t14,p7,a1).
tparc(t15,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
