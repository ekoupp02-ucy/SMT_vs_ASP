%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a2).
ptarc(p2,t5,a3).
ptarc(p2,t7,a5).
ptarcb(p2,t7,a0,a2).
ptarc(p3,t2,a1).
ptarc(p4,t3,a3).
ptarc(p5,t4,a3).
ptarc(p6,t2,a3).
ptarc(p7,t0,a3).
ptarc(p8,t6,a3).
ptarc(p9,t1,a3).
ptarc(p9,t1,a0).
ptarc(p9,t1,a1).
tparc(t0,p5,a3).
tparc(t1,p3,a1).
tparc(t1,p3,a0).
tparc(t1,p8,a3).
tparc(t2,p4,a3).
tparc(t2,p4,a1).
tparc(t3,p2,a3).
tparc(t4,p1,a3).
tparc(t5,p7,a3).
tparc(t6,p6,a3).
tparc(t7,p7,a5).
tparcb(t7,p7,a0,a2).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p2,a3,0).
holds(p2,a5,0).
holds(p3,a1,0).
holdsbonds(p2,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
