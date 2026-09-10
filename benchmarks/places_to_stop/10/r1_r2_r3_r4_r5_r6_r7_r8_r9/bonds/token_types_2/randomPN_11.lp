%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p0,t10,a0).
ptarc(p2,t0,a1).
ptarcb(p2,t6,a0,a1).
ptarc(p2,t9,a1).
ptarc(p3,t2,a0).
ptarc(p4,t3,a1).
ptarc(p5,t4,a1).
ptarc(p6,t5,a1).
ptarc(p7,t7,a1).
ptarc(p8,t8,a1).
ptarc(p9,t11,a0).
tparc(t0,p5,a1).
tparc(t1,p2,a1).
tparc(t2,p9,a0).
tparc(t3,p7,a1).
tparc(t4,p4,a1).
tparc(t5,p1,a1).
tparcb(t6,p2,a0,a1).
tparc(t7,p3,a1).
tparc(t8,p1,a1).
tparc(t9,p5,a1).
tparc(t10,p8,a0).
tparc(t11,p6,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
