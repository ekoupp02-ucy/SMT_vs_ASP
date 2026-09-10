%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t0,a0,a1).
ptarc(p0,t1,a0).
ptarc(p0,t5,a0).
ptarc(p0,t5,a1).
ptarcb(p2,t2,a0,a1).
ptarc(p4,t3,a0).
ptarc(p5,t4,a1).
ptarc(p6,t6,a1).
ptarc(p7,t7,a1).
ptarc(p8,t8,a0).
ptarc(p9,t9,a0).
tparcb(t0,p8,a0,a1).
tparc(t1,p4,a0).
tparcb(t2,p1,a0,a1).
tparc(t3,p9,a0).
tparc(t4,p3,a1).
tparc(t5,p1,a1).
tparc(t5,p1,a0).
tparc(t6,p1,a1).
tparc(t7,p6,a1).
tparc(t8,p7,a0).
tparc(t9,p2,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
