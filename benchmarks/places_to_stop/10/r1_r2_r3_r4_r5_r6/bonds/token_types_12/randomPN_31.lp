%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a7).
ptarc(p0,t7,a8).
ptarc(p2,t1,a6).
ptarc(p2,t1,a10).
ptarc(p2,t1,a4).
ptarc(p4,t3,a6).
ptarcb(p4,t3,a10,a4).
ptarc(p5,t0,a7).
ptarc(p5,t5,a4).
ptarc(p7,t6,a4).
ptarc(p8,t2,a4).
ptarc(p9,t8,a4).
tparc(t0,p9,a7).
tparc(t1,p1,a4).
tparc(t1,p3,a10).
tparc(t1,p6,a6).
tparc(t2,p7,a4).
tparc(t3,p2,a6).
tparcb(t3,p2,a10,a4).
tparc(t4,p5,a7).
tparc(t5,p9,a4).
tparc(t6,p9,a4).
tparc(t7,p8,a8).
tparc(t8,p4,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a6,0).
holdsbonds(p4,a10,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
