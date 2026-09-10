%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a2).
ptarc(p2,t4,a2).
ptarc(p3,t1,a2).
ptarcb(p4,t0,a0,a2).
ptarc(p5,t3,a3).
ptarc(p6,t8,a2).
ptarc(p7,t7,a2).
ptarc(p8,t6,a0).
ptarc(p9,t5,a1).
tparcb(t0,p8,a0,a2).
tparc(t1,p2,a2).
tparc(t2,p6,a2).
tparc(t3,p4,a3).
tparc(t4,p5,a2).
tparc(t5,p3,a1).
tparc(t6,p1,a0).
tparc(t7,p2,a2).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p5,a3,0).
holds(p9,a1,0).
holdsbonds(p4,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
