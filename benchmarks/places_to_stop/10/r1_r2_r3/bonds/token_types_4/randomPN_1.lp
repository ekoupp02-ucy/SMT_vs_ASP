%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a3).
ptarc(p2,t2,a1).
ptarcb(p2,t2,a2,a3).
ptarc(p3,t0,a1).
ptarc(p4,t1,a1).
ptarc(p5,t4,a1).
ptarc(p6,t5,a3).
ptarc(p7,t6,a3).
ptarc(p8,t7,a2).
ptarc(p9,t8,a1).
tparc(t0,p9,a1).
tparc(t1,p5,a1).
tparc(t2,p7,a1).
tparcb(t2,p7,a2,a3).
tparc(t3,p4,a3).
tparc(t4,p2,a1).
tparc(t5,p1,a3).
tparc(t6,p3,a3).
tparc(t7,p6,a2).
tparc(t8,p8,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p2,a1,0).
holdsbonds(p2,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
