%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a1).
ptarc(p2,t2,a0).
ptarc(p2,t5,a1).
ptarc(p2,t7,a0).
ptarc(p3,t3,a1).
ptarc(p4,t0,a0).
ptarc(p4,t8,a0).
ptarc(p5,t1,a0).
ptarc(p6,t4,a1).
ptarcb(p7,t9,a0,a1).
ptarc(p8,t3,a0).
ptarc(p9,t10,a1).
tparc(t0,p7,a0).
tparc(t1,p2,a0).
tparc(t2,p1,a0).
tparc(t3,p1,a0).
tparc(t3,p1,a1).
tparc(t4,p1,a1).
tparc(t5,p9,a1).
tparc(t6,p5,a1).
tparc(t7,p6,a0).
tparc(t8,p7,a0).
tparcb(t9,p3,a0,a1).
tparc(t10,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p7,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
