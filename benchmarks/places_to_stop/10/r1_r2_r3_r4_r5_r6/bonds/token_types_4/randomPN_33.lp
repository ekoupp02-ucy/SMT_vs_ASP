%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a3).
ptarc(p2,t4,a3).
ptarc(p3,t0,a3).
ptarc(p4,t3,a3).
ptarc(p5,t1,a3).
ptarc(p6,t8,a1).
ptarc(p6,t9,a1).
ptarc(p7,t2,a1).
ptarc(p8,t5,a0).
ptarcb(p8,t5,a1,a2).
ptarc(p9,t7,a0).
tparc(t0,p4,a3).
tparc(t1,p1,a3).
tparc(t2,p6,a1).
tparc(t3,p2,a3).
tparc(t4,p5,a3).
tparc(t5,p3,a0).
tparcb(t5,p3,a1,a2).
tparc(t6,p7,a3).
tparc(t7,p8,a0).
tparc(t8,p6,a1).
tparc(t9,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p8,a0,0).
holdsbonds(p8,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
