%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a2).
ptarc(p2,t0,a3).
ptarc(p3,t1,a1).
ptarcb(p3,t1,a2,a3).
ptarc(p4,t3,a3).
ptarc(p5,t4,a3).
ptarc(p6,t5,a1).
ptarc(p7,t2,a1).
ptarc(p8,t7,a3).
ptarc(p9,t8,a1).
tparc(t0,p5,a3).
tparc(t1,p9,a1).
tparcb(t1,p9,a2,a3).
tparc(t2,p6,a1).
tparc(t3,p2,a3).
tparc(t4,p8,a3).
tparc(t5,p3,a1).
tparc(t6,p7,a2).
tparc(t7,p1,a3).
tparc(t8,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p3,a1,0).
holdsbonds(p3,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
