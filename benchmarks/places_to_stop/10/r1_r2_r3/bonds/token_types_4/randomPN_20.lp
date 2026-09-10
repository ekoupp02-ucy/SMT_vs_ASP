%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p2,t5,a2).
ptarc(p3,t0,a2).
ptarc(p4,t3,a2).
ptarc(p5,t4,a2).
ptarc(p6,t8,a2).
ptarc(p7,t6,a2).
ptarc(p8,t7,a0).
ptarcb(p8,t7,a1,a3).
ptarc(p9,t1,a1).
tparc(t0,p7,a2).
tparc(t1,p8,a1).
tparc(t2,p3,a0).
tparc(t3,p5,a2).
tparc(t4,p2,a2).
tparc(t5,p6,a2).
tparc(t6,p4,a2).
tparc(t7,p1,a0).
tparcb(t7,p1,a1,a3).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p2,a2,0).
holdsbonds(p8,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
