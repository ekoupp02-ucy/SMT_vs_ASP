%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a3).
ptarc(p2,t0,a2).
ptarc(p3,t3,a2).
ptarc(p4,t2,a1).
ptarc(p5,t1,a1).
ptarc(p6,t6,a1).
ptarc(p7,t5,a2).
ptarc(p8,t7,a1).
ptarc(p9,t8,a2).
ptarcb(p9,t8,a2,a3).
tparc(t0,p9,a2).
tparc(t1,p6,a1).
tparc(t2,p8,a1).
tparc(t3,p4,a2).
tparc(t4,p5,a3).
tparc(t5,p2,a2).
tparc(t6,p7,a1).
tparc(t7,p1,a1).
tparc(t8,p3,a2).
tparcb(t8,p3,a2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p4,a1,0).
holdsbonds(p9,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
