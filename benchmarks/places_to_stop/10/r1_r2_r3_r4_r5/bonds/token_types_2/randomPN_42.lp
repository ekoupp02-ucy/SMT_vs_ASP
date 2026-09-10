%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a1).
ptarcb(p2,t1,a0,a1).
ptarcb(p2,t3,a0,a1).
ptarcb(p2,t7,a0,a1).
ptarc(p3,t2,a0).
ptarc(p4,t0,a0).
ptarc(p5,t5,a0).
ptarc(p6,t6,a1).
ptarc(p7,t8,a0).
ptarc(p9,t9,a1).
tparc(t0,p7,a0).
tparcb(t1,p1,a0,a1).
tparc(t2,p2,a0).
tparcb(t3,p8,a0,a1).
tparc(t4,p6,a1).
tparc(t5,p3,a0).
tparc(t6,p9,a1).
tparcb(t7,p8,a0,a1).
tparc(t8,p5,a0).
tparc(t9,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
