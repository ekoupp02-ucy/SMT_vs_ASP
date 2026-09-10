%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a7).
ptarc(p2,t5,a2).
ptarc(p3,t2,a3).
ptarc(p4,t3,a3).
ptarc(p5,t1,a3).
ptarcb(p5,t1,a3,a4).
ptarc(p6,t0,a3).
ptarc(p7,t6,a3).
ptarc(p8,t7,a1).
ptarc(p9,t8,a3).
tparc(t0,p9,a3).
tparc(t1,p3,a3).
tparcb(t1,p3,a3,a4).
tparc(t2,p4,a3).
tparc(t3,p7,a3).
tparc(t4,p5,a7).
tparc(t5,p6,a2).
tparc(t6,p2,a3).
tparc(t7,p1,a1).
tparc(t8,p8,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a2,0).
holds(p8,a1,0).
holdsbonds(p5,a3,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
