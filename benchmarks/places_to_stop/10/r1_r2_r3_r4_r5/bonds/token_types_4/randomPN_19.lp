%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p2,t1,a2).
ptarc(p2,t1,a3).
ptarc(p2,t1,a0).
ptarc(p2,t1,a1).
ptarc(p2,t7,a2).
ptarc(p2,t7,a3).
ptarcb(p2,t7,a0,a1).
ptarc(p3,t0,a1).
ptarc(p4,t3,a1).
ptarc(p6,t4,a0).
ptarc(p7,t5,a0).
ptarc(p8,t6,a0).
ptarc(p9,t8,a1).
tparc(t0,p9,a1).
tparc(t1,p5,a0).
tparc(t1,p5,a3).
tparc(t1,p6,a1).
tparc(t1,p6,a2).
tparc(t2,p7,a0).
tparc(t3,p3,a1).
tparc(t4,p1,a0).
tparc(t5,p4,a0).
tparc(t6,p2,a0).
tparc(t7,p5,a3).
tparc(t7,p6,a2).
tparcb(t7,p6,a0,a1).
tparc(t8,p8,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a2,0).
holds(p2,a3,0).
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
