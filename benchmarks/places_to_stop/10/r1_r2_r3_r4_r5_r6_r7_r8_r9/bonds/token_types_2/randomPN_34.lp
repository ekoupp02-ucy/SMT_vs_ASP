%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a0,a1).
ptarc(p0,t4,a1).
ptarc(p0,t6,a1).
ptarc(p2,t5,a1).
ptarcb(p3,t3,a0,a1).
ptarc(p3,t9,a0).
ptarc(p4,t11,a1).
ptarc(p5,t0,a1).
ptarc(p5,t10,a0).
ptarc(p6,t7,a1).
ptarc(p8,t8,a1).
ptarc(p9,t2,a1).
tparc(t0,p8,a1).
tparcb(t1,p1,a0,a1).
tparc(t2,p1,a1).
tparcb(t3,p7,a0,a1).
tparc(t4,p1,a1).
tparc(t5,p6,a1).
tparc(t6,p5,a1).
tparc(t7,p4,a1).
tparc(t8,p3,a1).
tparc(t9,p3,a0).
tparc(t10,p8,a0).
tparc(t11,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
