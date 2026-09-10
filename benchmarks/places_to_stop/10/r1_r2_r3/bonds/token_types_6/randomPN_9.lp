%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a0).
ptarc(p2,t2,a5).
ptarc(p3,t0,a0).
ptarc(p4,t3,a2).
ptarc(p5,t4,a1).
ptarc(p6,t1,a5).
ptarcb(p6,t1,a0,a2).
ptarc(p7,t5,a3).
ptarc(p8,t7,a0).
ptarc(p9,t8,a2).
tparc(t0,p8,a0).
tparc(t1,p4,a5).
tparcb(t1,p4,a0,a2).
tparc(t2,p3,a5).
tparc(t3,p9,a2).
tparc(t4,p2,a1).
tparc(t5,p6,a3).
tparc(t6,p7,a0).
tparc(t7,p1,a0).
tparc(t8,p5,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p2,a5,0).
holds(p5,a1,0).
holds(p7,a3,0).
holdsbonds(p6,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
