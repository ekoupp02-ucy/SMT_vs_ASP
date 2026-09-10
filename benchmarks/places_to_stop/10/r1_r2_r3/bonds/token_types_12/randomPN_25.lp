%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a2).
ptarc(p2,t4,a9).
ptarc(p3,t2,a10).
ptarc(p4,t3,a9).
ptarc(p5,t0,a6).
ptarc(p6,t5,a9).
ptarc(p7,t6,a2).
ptarc(p8,t7,a10).
ptarc(p9,t1,a7).
ptarcb(p9,t1,a2,a5).
tparc(t0,p1,a6).
tparc(t1,p7,a7).
tparcb(t1,p7,a2,a5).
tparc(t2,p8,a10).
tparc(t3,p2,a9).
tparc(t4,p6,a9).
tparc(t5,p5,a9).
tparc(t6,p3,a2).
tparc(t7,p4,a10).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a8,0).
holds(p2,a9,0).
holds(p3,a10,0).
holds(p5,a6,0).
holds(p9,a7,0).
holdsbonds(p9,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
