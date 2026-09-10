%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a10).
ptarc(p2,t1,a8).
ptarc(p3,t0,a11).
ptarc(p4,t3,a4).
ptarc(p5,t4,a5).
ptarc(p6,t5,a11).
ptarc(p7,t6,a3).
ptarcb(p7,t6,a10,a4).
ptarc(p8,t7,a5).
ptarc(p9,t2,a4).
tparc(t0,p6,a11).
tparc(t1,p1,a8).
tparc(t2,p4,a4).
tparc(t3,p7,a4).
tparc(t4,p8,a5).
tparc(t5,p5,a11).
tparc(t6,p3,a3).
tparcb(t6,p3,a10,a4).
tparc(t7,p2,a5).
tparc(t8,p9,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a8,0).
holds(p3,a11,0).
holds(p5,a5,0).
holds(p7,a3,0).
holdsbonds(p7,a10,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
