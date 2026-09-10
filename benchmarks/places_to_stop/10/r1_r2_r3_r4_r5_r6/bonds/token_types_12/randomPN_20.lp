%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t5,a11).
ptarc(p2,t6,a5).
ptarc(p3,t4,a10).
ptarc(p4,t0,a9).
ptarc(p4,t0,a11).
ptarc(p4,t0,a8).
ptarc(p5,t3,a11).
ptarc(p6,t2,a3).
ptarc(p7,t7,a3).
ptarc(p8,t8,a10).
ptarcb(p8,t8,a11,a4).
tparc(t0,p1,a11).
tparc(t0,p9,a8).
tparc(t0,p9,a9).
tparc(t1,p2,a5).
tparc(t2,p7,a3).
tparc(t3,p2,a11).
tparc(t4,p8,a10).
tparc(t5,p5,a11).
tparc(t6,p6,a5).
tparc(t7,p3,a3).
tparc(t8,p4,a10).
tparcb(t8,p4,a11,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p3,a10,0).
holds(p4,a8,0).
holds(p4,a9,0).
holds(p6,a3,0).
holdsbonds(p8,a11,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
