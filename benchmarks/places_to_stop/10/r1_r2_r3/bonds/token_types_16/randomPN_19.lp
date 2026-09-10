%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a10).
ptarcb(p0,t3,a10,a12).
ptarc(p2,t0,a3).
ptarc(p3,t1,a10).
ptarc(p4,t2,a11).
ptarc(p5,t4,a11).
ptarc(p6,t5,a5).
ptarc(p7,t8,a3).
ptarc(p8,t7,a10).
ptarc(p9,t6,a4).
tparc(t0,p7,a3).
tparc(t1,p2,a10).
tparc(t2,p5,a11).
tparc(t3,p8,a10).
tparcb(t3,p8,a10,a12).
tparc(t4,p3,a11).
tparc(t5,p1,a5).
tparc(t6,p6,a4).
tparc(t7,p4,a10).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a3,0).
holds(p4,a11,0).
holds(p6,a5,0).
holds(p9,a4,0).
holdsbonds(p0,a10,a12,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
