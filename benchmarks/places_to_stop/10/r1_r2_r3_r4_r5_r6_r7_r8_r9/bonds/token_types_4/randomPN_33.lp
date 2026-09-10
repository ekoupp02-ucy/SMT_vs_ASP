%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a1).
ptarcb(p2,t0,a0,a2).
ptarc(p2,t3,a3).
ptarc(p2,t4,a2).
ptarc(p3,t3,a0).
ptarc(p3,t4,a3).
ptarc(p3,t8,a1).
ptarc(p4,t0,a3).
ptarc(p5,t6,a2).
ptarc(p5,t9,a0).
ptarc(p6,t5,a1).
ptarc(p7,t1,a2).
ptarcb(p7,t1,a1,a3).
ptarcb(p8,t2,a1,a3).
ptarc(p9,t0,a1).
ptarc(p9,t3,a1).
ptarc(p9,t4,a0).
tparcb(t0,p5,a0,a2).
tparcb(t0,p1,a1,a3).
tparc(t1,p2,a2).
tparcb(t1,p2,a1,a3).
tparcb(t2,p4,a1,a3).
tparc(t3,p1,a1).
tparc(t3,p5,a0).
tparc(t3,p5,a3).
tparc(t4,p1,a3).
tparc(t4,p5,a2).
tparc(t4,p5,a0).
tparc(t5,p3,a1).
tparc(t6,p6,a2).
tparc(t7,p7,a1).
tparc(t8,p8,a1).
tparc(t9,p1,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p2,a3,0).
holdsbonds(p2,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
