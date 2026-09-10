%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p0,t6,a0).
ptarc(p2,t1,a0).
ptarc(p2,t1,a1).
ptarc(p3,t3,a0).
ptarc(p4,t4,a0).
ptarc(p5,t5,a0).
ptarc(p6,t7,a0).
ptarcb(p8,t0,a0,a1).
ptarcb(p8,t8,a0,a1).
ptarc(p9,t9,a0).
tparcb(t0,p1,a0,a1).
tparc(t1,p1,a0).
tparc(t1,p7,a1).
tparc(t2,p3,a0).
tparc(t3,p5,a0).
tparc(t4,p2,a0).
tparc(t5,p4,a0).
tparc(t6,p9,a0).
tparc(t7,p8,a0).
tparcb(t8,p1,a0,a1).
tparc(t9,p6,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p8,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
