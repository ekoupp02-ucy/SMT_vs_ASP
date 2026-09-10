%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a8).
ptarc(p3,t0,a4).
ptarc(p3,t0,a0).
ptarc(p4,t2,a2).
ptarc(p4,t5,a0).
ptarc(p5,t3,a0).
ptarc(p6,t1,a5).
ptarc(p7,t7,a4).
ptarc(p8,t6,a0).
ptarc(p9,t8,a0).
ptarcb(p9,t8,a5,a9).
tparc(t0,p5,a0).
tparc(t0,p7,a4).
tparc(t1,p9,a5).
tparc(t2,p2,a2).
tparc(t3,p4,a0).
tparc(t4,p6,a8).
tparc(t5,p2,a0).
tparc(t6,p1,a0).
tparc(t7,p8,a4).
tparc(t8,p3,a0).
tparcb(t8,p3,a5,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p3,a0,0).
holds(p3,a4,0).
holds(p4,a2,0).
holdsbonds(p9,a5,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
