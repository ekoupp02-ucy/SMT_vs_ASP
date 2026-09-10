%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p0,t2,a1).
ptarc(p0,t5,a2).
ptarc(p0,t6,a3).
ptarc(p2,t7,a3).
ptarc(p3,t4,a3).
ptarc(p4,t4,a1).
ptarc(p5,t3,a1).
ptarcb(p5,t3,a0,a2).
ptarc(p6,t5,a0).
ptarc(p6,t8,a2).
ptarc(p7,t2,a2).
ptarc(p7,t2,a3).
ptarc(p7,t2,a0).
ptarc(p8,t0,a2).
ptarc(p9,t9,a3).
tparc(t0,p1,a2).
tparc(t1,p1,a2).
tparc(t2,p3,a3).
tparc(t2,p3,a0).
tparc(t2,p4,a2).
tparc(t2,p4,a1).
tparc(t3,p1,a1).
tparcb(t3,p1,a0,a2).
tparc(t4,p2,a1).
tparc(t4,p2,a3).
tparc(t5,p6,a0).
tparc(t5,p1,a2).
tparc(t6,p9,a3).
tparc(t7,p8,a3).
tparc(t8,p6,a2).
tparc(t9,p5,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holdsbonds(p5,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
