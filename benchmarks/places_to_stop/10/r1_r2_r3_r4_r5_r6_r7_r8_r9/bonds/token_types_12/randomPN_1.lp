%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a5).
ptarc(p2,t1,a5).
ptarc(p4,t4,a10).
ptarc(p4,t8,a10).
ptarc(p5,t3,a2).
ptarc(p6,t2,a10).
ptarc(p7,t7,a5).
ptarc(p8,t5,a0).
ptarc(p9,t0,a1).
ptarc(p9,t0,a5).
ptarc(p9,t0,a2).
ptarcb(p9,t0,a10,a11).
tparc(t0,p2,a5).
tparc(t0,p1,a1).
tparcb(t0,p5,a10,a11).
tparcb(t0,p5,a11,a2).
tparc(t1,p2,a5).
tparc(t2,p4,a10).
tparc(t3,p3,a2).
tparc(t4,p4,a10).
tparc(t5,p6,a0).
tparc(t6,p7,a5).
tparc(t7,p8,a5).
tparc(t8,p9,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p5,a2,0).
holds(p8,a0,0).
holds(p9,a1,0).
holdsbonds(p9,a10,a11,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
