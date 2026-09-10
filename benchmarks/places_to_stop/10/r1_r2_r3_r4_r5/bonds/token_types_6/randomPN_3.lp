%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a2).
ptarc(p2,t1,a2).
ptarc(p3,t6,a3).
ptarc(p4,t3,a4).
ptarc(p5,t5,a1).
ptarc(p6,t0,a3).
ptarc(p7,t2,a4).
ptarc(p8,t4,a1).
ptarc(p9,t8,a2).
ptarcb(p9,t8,a2,a5).
tparc(t0,p3,a3).
tparc(t1,p1,a2).
tparc(t2,p4,a4).
tparc(t3,p2,a4).
tparc(t4,p5,a1).
tparc(t5,p6,a1).
tparc(t6,p7,a3).
tparc(t7,p9,a2).
tparc(t8,p8,a2).
tparcb(t8,p8,a2,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p3,a3,0).
holds(p4,a4,0).
holds(p5,a1,0).
holdsbonds(p9,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
