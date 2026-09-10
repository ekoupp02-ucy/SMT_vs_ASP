%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p0,t7,a0).
ptarc(p2,t3,a1).
ptarc(p3,t6,a1).
ptarc(p4,t8,a1).
ptarc(p5,t4,a0).
ptarc(p6,t5,a3).
ptarc(p7,t1,a3).
ptarc(p8,t0,a2).
ptarcb(p8,t0,a0,a1).
tparcb(t0,p1,a0,a1).
tparc(t0,p9,a2).
tparc(t1,p6,a3).
tparc(t2,p3,a1).
tparc(t3,p4,a1).
tparc(t4,p2,a0).
tparc(t5,p5,a3).
tparc(t6,p7,a1).
tparc(t7,p3,a0).
tparc(t8,p8,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p6,a3,0).
holds(p8,a2,0).
holdsbonds(p8,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
