%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t2,a0,a1).
ptarc(p0,t7,a1).
ptarc(p2,t5,a1).
ptarc(p2,t6,a0).
ptarc(p2,t11,a1).
ptarc(p3,t4,a0).
ptarcb(p3,t8,a0,a1).
ptarc(p3,t10,a0).
ptarc(p4,t3,a0).
ptarc(p5,t9,a1).
ptarc(p6,t0,a1).
ptarc(p7,t1,a0).
ptarc(p8,t13,a1).
ptarc(p9,t12,a0).
tparc(t0,p8,a1).
tparc(t1,p1,a0).
tparcb(t2,p3,a0,a1).
tparc(t3,p2,a0).
tparc(t4,p3,a0).
tparc(t5,p1,a1).
tparc(t6,p2,a0).
tparc(t7,p5,a1).
tparcb(t8,p6,a0,a1).
tparc(t9,p7,a1).
tparc(t10,p1,a0).
tparc(t11,p1,a1).
tparc(t12,p1,a0).
tparc(t13,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
