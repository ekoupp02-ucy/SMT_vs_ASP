%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p2,t2,a1).
ptarc(p3,t6,a1).
ptarc(p4,t5,a3).
ptarc(p5,t4,a3).
ptarc(p6,t3,a1).
ptarc(p7,t0,a0).
ptarc(p8,t7,a0).
ptarcb(p8,t7,a0,a2).
ptarc(p9,t8,a1).
tparc(t0,p8,a0).
tparc(t1,p5,a3).
tparc(t2,p9,a1).
tparc(t3,p1,a1).
tparc(t4,p2,a3).
tparc(t5,p6,a3).
tparc(t6,p7,a1).
tparc(t7,p4,a0).
tparcb(t7,p4,a0,a2).
tparc(t8,p3,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p2,a1,0).
holdsbonds(p8,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
