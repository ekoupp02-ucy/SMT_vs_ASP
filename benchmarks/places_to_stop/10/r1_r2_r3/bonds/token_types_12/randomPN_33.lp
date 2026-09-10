%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p2,t1,a9).
ptarc(p3,t6,a3).
ptarc(p4,t3,a8).
ptarc(p5,t4,a8).
ptarc(p6,t5,a3).
ptarcb(p6,t5,a3,a7).
ptarc(p7,t0,a8).
ptarc(p8,t7,a3).
ptarc(p9,t8,a9).
tparc(t0,p4,a8).
tparc(t1,p9,a9).
tparc(t2,p6,a3).
tparc(t3,p2,a8).
tparc(t4,p1,a8).
tparc(t5,p3,a3).
tparcb(t5,p3,a3,a7).
tparc(t6,p8,a3).
tparc(t7,p7,a3).
tparc(t8,p5,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a9,0).
holds(p4,a8,0).
holdsbonds(p6,a3,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
