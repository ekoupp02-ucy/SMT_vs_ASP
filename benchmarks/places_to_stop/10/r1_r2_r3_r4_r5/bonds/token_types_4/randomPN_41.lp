%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarcb(p0,t1,a1,a2).
ptarc(p0,t4,a1).
ptarc(p2,t3,a2).
ptarc(p3,t3,a3).
ptarc(p4,t0,a2).
ptarcb(p4,t0,a0,a3).
ptarc(p5,t2,a3).
ptarc(p5,t2,a0).
ptarc(p5,t2,a1).
ptarc(p5,t2,a2).
ptarc(p6,t5,a2).
ptarc(p8,t6,a0).
ptarc(p9,t7,a1).
tparc(t0,p7,a2).
tparcb(t0,p8,a0,a3).
tparcb(t1,p1,a1,a2).
tparc(t1,p7,a3).
tparcb(t2,p9,a1,a3).
tparc(t2,p2,a0).
tparc(t2,p2,a2).
tparcb(t3,p6,a2,a3).
tparc(t4,p5,a1).
tparc(t5,p4,a2).
tparc(t6,p1,a0).
tparc(t7,p3,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a1,a2,0).
holdsbonds(p4,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
