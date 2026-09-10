%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p2,t5,a1).
ptarc(p3,t8,a3).
ptarc(p4,t4,a3).
ptarc(p5,t3,a1).
ptarcb(p5,t3,a1,a3).
ptarc(p6,t2,a3).
ptarc(p7,t0,a2).
ptarc(p8,t7,a3).
ptarc(p9,t6,a3).
tparc(t0,p1,a2).
tparc(t1,p4,a3).
tparc(t2,p3,a3).
tparc(t3,p2,a1).
tparcb(t3,p2,a1,a3).
tparc(t4,p5,a3).
tparc(t5,p6,a1).
tparc(t6,p8,a3).
tparc(t7,p7,a3).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p7,a2,0).
holdsbonds(p5,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
