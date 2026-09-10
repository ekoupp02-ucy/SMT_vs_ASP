%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a3).
ptarc(p2,t4,a1).
ptarc(p3,t2,a1).
ptarc(p4,t6,a2).
ptarc(p5,t3,a1).
ptarc(p6,t1,a1).
ptarc(p7,t0,a0).
ptarc(p8,t7,a1).
ptarc(p9,t8,a2).
ptarcb(p9,t8,a2,a3).
tparc(t0,p1,a0).
tparc(t1,p3,a1).
tparc(t2,p2,a1).
tparc(t3,p8,a1).
tparc(t4,p5,a1).
tparc(t5,p6,a3).
tparc(t6,p9,a2).
tparc(t7,p4,a1).
tparc(t8,p7,a2).
tparcb(t8,p7,a2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a1,0).
holds(p7,a0,0).
holdsbonds(p9,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
