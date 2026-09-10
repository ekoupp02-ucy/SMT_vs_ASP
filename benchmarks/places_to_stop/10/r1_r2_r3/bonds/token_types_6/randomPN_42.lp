%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p2,t5,a1).
ptarc(p3,t1,a1).
ptarc(p4,t8,a3).
ptarc(p5,t4,a3).
ptarc(p6,t0,a3).
ptarc(p7,t6,a3).
ptarcb(p7,t6,a3,a5).
ptarc(p8,t7,a2).
ptarc(p9,t3,a2).
tparc(t0,p5,a3).
tparc(t1,p2,a1).
tparc(t2,p3,a0).
tparc(t3,p8,a2).
tparc(t4,p7,a3).
tparc(t5,p6,a1).
tparc(t6,p4,a3).
tparcb(t6,p4,a3,a5).
tparc(t7,p1,a2).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p2,a1,0).
holds(p8,a2,0).
holdsbonds(p7,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
