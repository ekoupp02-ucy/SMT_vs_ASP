%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p0,t8,a1).
ptarc(p2,t0,a2).
ptarc(p2,t2,a2).
ptarcb(p3,t3,a1,a3).
ptarc(p4,t4,a3).
ptarc(p5,t1,a3).
ptarc(p5,t1,a1).
ptarc(p5,t1,a0).
ptarc(p6,t6,a1).
ptarc(p8,t8,a0).
ptarcb(p9,t7,a0,a2).
tparc(t0,p1,a2).
tparc(t1,p3,a3).
tparc(t1,p3,a0).
tparc(t1,p7,a1).
tparc(t2,p1,a2).
tparcb(t3,p6,a1,a3).
tparc(t4,p2,a3).
tparc(t5,p5,a1).
tparc(t6,p4,a1).
tparcb(t7,p1,a0,a2).
tparcb(t8,p9,a0,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p3,a1,a3,0).
holdsbonds(p9,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
