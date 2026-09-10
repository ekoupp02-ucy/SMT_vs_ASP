%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p2,t0,a1).
ptarc(p3,t4,a1).
ptarc(p4,t3,a1).
ptarc(p5,t1,a0).
ptarc(p6,t6,a2).
ptarcb(p6,t6,a1,a3).
ptarc(p7,t7,a2).
ptarc(p8,t5,a0).
ptarc(p9,t8,a1).
tparc(t0,p9,a1).
tparc(t1,p2,a0).
tparc(t2,p4,a1).
tparc(t3,p3,a1).
tparc(t4,p5,a1).
tparc(t5,p1,a0).
tparc(t6,p7,a2).
tparcb(t6,p7,a1,a3).
tparc(t7,p8,a2).
tparc(t8,p6,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p5,a0,0).
holds(p6,a2,0).
holdsbonds(p6,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
