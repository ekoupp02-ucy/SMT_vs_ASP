%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a2).
ptarc(p2,t4,a10).
ptarc(p2,t6,a5).
ptarcb(p3,t2,a7,a8).
ptarc(p4,t3,a7).
ptarc(p5,t5,a4).
ptarc(p7,t0,a4).
ptarc(p8,t7,a7).
ptarc(p9,t1,a5).
ptarc(p9,t1,a8).
ptarc(p9,t1,a7).
ptarc(p9,t1,a10).
tparc(t0,p5,a4).
tparcb(t1,p3,a10,a8).
tparc(t1,p6,a7).
tparc(t1,p6,a5).
tparcb(t2,p4,a7,a8).
tparc(t3,p8,a7).
tparc(t4,p1,a10).
tparc(t5,p1,a4).
tparc(t6,p7,a5).
tparc(t7,p2,a7).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a10,0).
holds(p2,a5,0).
holds(p5,a4,0).
holdsbonds(p3,a7,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
