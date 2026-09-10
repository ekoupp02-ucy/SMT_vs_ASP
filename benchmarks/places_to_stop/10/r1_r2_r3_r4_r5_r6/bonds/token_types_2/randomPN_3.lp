%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t9,a1).
ptarc(p2,t3,a1).
ptarc(p2,t8,a1).
ptarc(p3,t0,a1).
ptarc(p3,t0,a0).
ptarc(p4,t6,a1).
ptarcb(p4,t6,a0,a1).
ptarc(p5,t5,a1).
ptarc(p6,t4,a0).
ptarc(p7,t2,a1).
ptarc(p8,t7,a1).
ptarc(p9,t1,a1).
tparc(t0,p5,a0).
tparc(t0,p5,a1).
tparc(t1,p4,a1).
tparc(t2,p3,a1).
tparc(t3,p8,a1).
tparc(t4,p1,a0).
tparc(t5,p6,a1).
tparc(t6,p7,a1).
tparcb(t6,p7,a0,a1).
tparc(t7,p2,a1).
tparc(t8,p8,a1).
tparc(t9,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p4,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
