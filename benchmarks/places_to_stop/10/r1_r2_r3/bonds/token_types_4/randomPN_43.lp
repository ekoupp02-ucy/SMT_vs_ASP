%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a3).
ptarc(p2,t5,a2).
ptarc(p3,t0,a3).
ptarcb(p3,t0,a0,a1).
ptarc(p4,t3,a2).
ptarc(p5,t1,a2).
ptarc(p6,t8,a2).
ptarc(p7,t6,a3).
ptarc(p8,t7,a1).
ptarc(p9,t2,a3).
tparc(t0,p8,a3).
tparcb(t0,p8,a0,a1).
tparc(t1,p4,a2).
tparc(t2,p7,a3).
tparc(t3,p2,a2).
tparc(t4,p5,a3).
tparc(t5,p6,a2).
tparc(t6,p3,a3).
tparc(t7,p1,a1).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p2,a2,0).
holdsbonds(p3,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
