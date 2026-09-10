%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p2,t0,a4).
ptarc(p3,t6,a0).
ptarcb(p4,t1,a1,a3).
ptarc(p5,t4,a0).
ptarc(p6,t5,a1).
ptarc(p7,t3,a2).
ptarc(p7,t3,a3).
ptarc(p7,t3,a1).
ptarc(p9,t7,a4).
tparc(t0,p9,a4).
tparcb(t1,p6,a1,a3).
tparc(t2,p5,a0).
tparcb(t3,p8,a2,a3).
tparc(t3,p4,a1).
tparc(t4,p3,a0).
tparc(t5,p2,a1).
tparc(t6,p7,a0).
tparc(t7,p1,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a4,0).
holds(p7,a2,0).
holdsbonds(p4,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
