%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a5).
ptarc(p2,t6,a7).
ptarcb(p2,t6,a2,a5).
ptarc(p3,t1,a7).
ptarc(p4,t5,a3).
ptarc(p5,t4,a1).
ptarc(p6,t0,a2).
ptarc(p7,t3,a1).
ptarc(p8,t7,a7).
ptarc(p9,t8,a1).
tparc(t0,p1,a2).
tparc(t1,p8,a7).
tparc(t2,p3,a5).
tparc(t3,p5,a1).
tparc(t4,p9,a1).
tparc(t5,p6,a3).
tparc(t6,p7,a7).
tparcb(t6,p7,a2,a5).
tparc(t7,p2,a7).
tparc(t8,p4,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p2,a7,0).
holds(p4,a3,0).
holds(p5,a1,0).
holdsbonds(p2,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
