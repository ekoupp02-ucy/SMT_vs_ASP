%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t0,a0,a3).
ptarc(p0,t5,a0).
ptarc(p0,t8,a0).
ptarc(p2,t4,a3).
ptarc(p2,t5,a2).
ptarc(p3,t0,a2).
ptarc(p3,t2,a2).
ptarc(p4,t3,a2).
ptarc(p5,t1,a2).
ptarc(p5,t1,a0).
ptarc(p5,t1,a1).
ptarc(p5,t0,a1).
ptarc(p6,t6,a0).
ptarc(p7,t2,a0).
ptarcb(p7,t7,a1,a2).
ptarc(p8,t9,a1).
ptarc(p9,t2,a3).
tparc(t0,p3,a2).
tparcb(t0,p3,a0,a3).
tparc(t0,p8,a1).
tparc(t1,p1,a1).
tparc(t1,p6,a0).
tparc(t1,p6,a2).
tparc(t2,p2,a3).
tparc(t2,p2,a0).
tparc(t2,p2,a2).
tparc(t3,p1,a2).
tparc(t4,p2,a3).
tparcb(t5,p5,a0,a2).
tparc(t6,p2,a0).
tparcb(t7,p7,a1,a2).
tparc(t8,p8,a0).
tparc(t9,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a3,0).
holdsbonds(p7,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
