%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a0).
ptarc(p0,t4,a0).
ptarc(p2,t2,a0).
ptarc(p3,t1,a0).
ptarcb(p3,t1,a1,a3).
ptarc(p4,t0,a3).
ptarc(p4,t0,a1).
ptarcb(p4,t0,a0,a2).
ptarc(p4,t7,a0).
ptarc(p5,t5,a0).
ptarc(p6,t6,a0).
ptarc(p8,t8,a1).
ptarc(p9,t9,a0).
tparcb(t0,p1,a0,a2).
tparcb(t0,p1,a2,a3).
tparc(t0,p8,a1).
tparc(t1,p1,a0).
tparcb(t1,p1,a1,a3).
tparc(t2,p2,a0).
tparc(t3,p6,a0).
tparc(t4,p5,a0).
tparc(t5,p9,a0).
tparc(t6,p3,a0).
tparc(t7,p3,a0).
tparc(t8,p7,a1).
tparc(t9,p4,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p3,a1,a3,0).
holdsbonds(p4,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
