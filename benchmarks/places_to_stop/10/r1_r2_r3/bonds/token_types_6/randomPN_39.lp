%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a2).
ptarc(p2,t3,a1).
ptarc(p3,t5,a5).
ptarc(p4,t1,a0).
ptarcb(p4,t1,a0,a3).
ptarc(p5,t2,a3).
ptarc(p6,t0,a4).
ptarc(p7,t6,a3).
ptarc(p8,t7,a4).
ptarc(p9,t4,a4).
tparc(t0,p8,a4).
tparc(t1,p1,a0).
tparcb(t1,p1,a0,a3).
tparc(t2,p7,a3).
tparc(t3,p4,a1).
tparc(t4,p5,a4).
tparc(t5,p6,a5).
tparc(t6,p3,a3).
tparc(t7,p2,a4).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p2,a1,0).
holds(p3,a5,0).
holds(p6,a4,0).
holdsbonds(p4,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
