%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a0,a1).
ptarc(p0,t4,a0).
ptarc(p0,t4,a1).
ptarc(p0,t5,a0).
ptarc(p0,t7,a1).
ptarc(p2,t10,a0).
ptarc(p3,t2,a0).
ptarc(p3,t6,a1).
ptarcb(p5,t3,a0,a1).
ptarc(p6,t0,a1).
ptarc(p6,t0,a0).
ptarc(p7,t8,a1).
ptarc(p8,t9,a1).
ptarc(p9,t11,a1).
tparc(t0,p4,a0).
tparc(t0,p3,a1).
tparcb(t1,p1,a0,a1).
tparc(t2,p2,a0).
tparcb(t3,p1,a0,a1).
tparc(t4,p3,a1).
tparc(t4,p1,a0).
tparc(t5,p5,a0).
tparc(t6,p3,a1).
tparc(t7,p8,a1).
tparc(t8,p6,a1).
tparc(t9,p7,a1).
tparc(t10,p2,a0).
tparc(t11,p1,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
