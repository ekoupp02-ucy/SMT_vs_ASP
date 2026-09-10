%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t0,a0,a1).
ptarcb(p0,t2,a0,a1).
ptarcb(p0,t7,a0,a1).
ptarcb(p0,t9,a0,a1).
ptarc(p0,t12,a0).
ptarc(p3,t3,a1).
ptarc(p4,t4,a0).
ptarc(p5,t5,a1).
ptarc(p5,t10,a0).
ptarc(p6,t8,a0).
ptarc(p6,t11,a0).
ptarcb(p7,t1,a0,a1).
ptarcb(p9,t6,a0,a1).
tparcb(t0,p1,a0,a1).
tparcb(t1,p3,a0,a1).
tparcb(t2,p1,a0,a1).
tparc(t3,p5,a1).
tparc(t4,p6,a0).
tparc(t5,p4,a1).
tparcb(t6,p8,a0,a1).
tparcb(t7,p8,a0,a1).
tparc(t8,p2,a0).
tparcb(t9,p7,a0,a1).
tparc(t10,p4,a0).
tparc(t11,p3,a0).
tparc(t12,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
