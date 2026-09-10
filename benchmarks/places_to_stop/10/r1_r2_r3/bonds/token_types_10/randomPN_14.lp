%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a3).
ptarc(p2,t1,a6).
ptarc(p3,t6,a5).
ptarc(p4,t5,a3).
ptarc(p5,t0,a0).
ptarc(p6,t2,a5).
ptarc(p7,t8,a4).
ptarcb(p7,t8,a2,a5).
ptarc(p8,t7,a0).
ptarc(p9,t4,a1).
tparc(t0,p8,a0).
tparc(t1,p1,a6).
tparc(t2,p3,a5).
tparc(t3,p4,a3).
tparc(t4,p5,a1).
tparc(t5,p6,a3).
tparc(t6,p7,a5).
tparc(t7,p2,a0).
tparc(t8,p9,a4).
tparcb(t8,p9,a2,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a6,0).
holds(p5,a0,0).
holds(p7,a4,0).
holds(p9,a1,0).
holdsbonds(p7,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
