%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a0).
ptarcb(p0,t0,a4,a8).
ptarc(p2,t2,a2).
ptarc(p3,t7,a8).
ptarc(p4,t3,a8).
ptarc(p5,t4,a8).
ptarc(p6,t5,a2).
ptarc(p7,t6,a8).
ptarc(p8,t1,a7).
ptarc(p9,t8,a8).
tparc(t0,p5,a0).
tparcb(t0,p5,a4,a8).
tparc(t1,p1,a7).
tparc(t2,p6,a2).
tparc(t3,p7,a8).
tparc(t4,p2,a8).
tparc(t5,p4,a2).
tparc(t6,p3,a8).
tparc(t7,p9,a8).
tparc(t8,p8,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a2,0).
holds(p8,a7,0).
holdsbonds(p0,a4,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
