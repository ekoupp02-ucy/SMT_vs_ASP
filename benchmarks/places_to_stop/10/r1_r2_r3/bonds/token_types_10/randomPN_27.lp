%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t6,a8).
ptarc(p3,t3,a9).
ptarc(p4,t5,a8).
ptarc(p5,t4,a5).
ptarc(p6,t2,a8).
ptarcb(p6,t2,a3,a7).
ptarc(p7,t0,a4).
ptarc(p8,t7,a9).
ptarc(p9,t8,a8).
tparc(t0,p1,a4).
tparc(t1,p5,a5).
tparc(t2,p2,a8).
tparcb(t2,p2,a3,a7).
tparc(t3,p8,a9).
tparc(t4,p3,a5).
tparc(t5,p6,a8).
tparc(t6,p9,a8).
tparc(t7,p4,a9).
tparc(t8,p7,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a8,0).
holds(p3,a9,0).
holds(p7,a4,0).
holdsbonds(p6,a3,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
