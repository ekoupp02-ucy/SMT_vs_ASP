%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t4,a1).
ptarc(p2,t7,a2).
ptarc(p3,t2,a3).
ptarc(p3,t2,a1).
ptarc(p3,t2,a0).
ptarc(p3,t2,a2).
ptarc(p4,t3,a3).
ptarc(p5,t5,a3).
ptarc(p6,t4,a3).
ptarcb(p6,t8,a0,a3).
ptarc(p7,t6,a3).
ptarc(p9,t0,a3).
tparc(t0,p1,a3).
tparc(t1,p3,a0).
tparc(t2,p2,a1).
tparc(t2,p2,a2).
tparc(t2,p6,a0).
tparc(t2,p6,a3).
tparc(t3,p5,a3).
tparcb(t4,p7,a1,a3).
tparc(t5,p1,a3).
tparc(t6,p4,a3).
tparc(t7,p8,a2).
tparcb(t8,p9,a0,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a1,0).
holds(p2,a2,0).
holdsbonds(p6,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
