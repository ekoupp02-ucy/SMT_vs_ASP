%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a8).
ptarc(p2,t6,a10).
ptarc(p3,t0,a0).
ptarcb(p3,t0,a10,a7).
ptarc(p4,t2,a11).
ptarc(p5,t1,a10).
ptarc(p6,t5,a11).
ptarc(p7,t4,a2).
ptarc(p8,t7,a7).
ptarc(p9,t8,a2).
tparc(t0,p8,a0).
tparcb(t0,p8,a10,a7).
tparc(t1,p1,a10).
tparc(t2,p6,a11).
tparc(t3,p4,a8).
tparc(t4,p9,a2).
tparc(t5,p3,a11).
tparc(t6,p7,a10).
tparc(t7,p2,a7).
tparc(t8,p5,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a0,0).
holds(p4,a11,0).
holds(p7,a2,0).
holdsbonds(p3,a10,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
