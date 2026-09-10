%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a1).
ptarc(p2,t2,a4).
ptarc(p3,t0,a3).
ptarc(p4,t1,a2).
ptarc(p5,t8,a4).
ptarc(p6,t5,a4).
ptarc(p7,t6,a3).
ptarcb(p7,t6,a3,a6).
ptarc(p8,t7,a2).
ptarc(p9,t4,a1).
tparc(t0,p7,a3).
tparc(t1,p8,a2).
tparc(t2,p6,a4).
tparc(t3,p4,a1).
tparc(t4,p3,a1).
tparc(t5,p5,a4).
tparc(t6,p1,a3).
tparcb(t6,p1,a3,a6).
tparc(t7,p2,a2).
tparc(t8,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p2,a4,0).
holds(p4,a2,0).
holdsbonds(p7,a3,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
