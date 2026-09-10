%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a3).
ptarc(p2,t2,a4).
ptarc(p3,t0,a2).
ptarc(p4,t3,a4).
ptarc(p5,t7,a2).
ptarc(p6,t1,a4).
ptarc(p7,t6,a1).
ptarcb(p7,t6,a2,a3).
ptarc(p8,t4,a3).
ptarc(p9,t8,a3).
tparc(t0,p5,a2).
tparc(t1,p4,a4).
tparc(t2,p3,a4).
tparc(t3,p2,a4).
tparc(t4,p7,a3).
tparc(t5,p9,a3).
tparc(t6,p1,a1).
tparcb(t6,p1,a2,a3).
tparc(t7,p8,a2).
tparc(t8,p6,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a4,0).
holds(p7,a1,0).
holdsbonds(p7,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
