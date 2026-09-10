%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a0).
ptarc(p0,t8,a1).
ptarc(p2,t9,a0).
ptarcb(p2,t9,a0,a1).
ptarc(p3,t0,a1).
ptarc(p4,t6,a1).
ptarc(p5,t5,a1).
ptarc(p6,t4,a0).
ptarc(p7,t1,a1).
ptarc(p8,t2,a0).
ptarc(p9,t7,a1).
tparc(t0,p4,a1).
tparc(t1,p5,a1).
tparc(t2,p3,a0).
tparc(t3,p3,a0).
tparc(t4,p2,a0).
tparc(t5,p1,a1).
tparc(t6,p6,a1).
tparc(t7,p7,a1).
tparc(t8,p8,a1).
tparc(t9,p9,a0).
tparcb(t9,p9,a0,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
