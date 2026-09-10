%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a4).
ptarc(p2,t7,a3).
ptarc(p3,t2,a5).
ptarc(p4,t6,a2).
ptarc(p5,t4,a1).
ptarcb(p5,t4,a2,a5).
ptarc(p6,t1,a3).
ptarc(p7,t8,a2).
ptarc(p8,t3,a2).
ptarc(p9,t0,a2).
tparc(t0,p5,a2).
tparc(t1,p2,a3).
tparc(t2,p1,a5).
tparc(t3,p4,a2).
tparc(t4,p3,a1).
tparcb(t4,p3,a2,a5).
tparc(t5,p6,a4).
tparc(t6,p7,a2).
tparc(t7,p8,a3).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a3,0).
holds(p5,a1,0).
holdsbonds(p5,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
