%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a8).
ptarcb(p0,t4,a10,a5).
ptarc(p2,t0,a11).
ptarc(p3,t6,a7).
ptarc(p4,t3,a3).
ptarc(p5,t1,a3).
ptarc(p6,t5,a5).
ptarc(p7,t2,a9).
ptarc(p8,t7,a7).
ptarc(p9,t8,a3).
tparc(t0,p1,a11).
tparc(t1,p4,a3).
tparc(t2,p2,a9).
tparc(t3,p9,a3).
tparc(t4,p6,a8).
tparcb(t4,p6,a10,a5).
tparc(t5,p5,a5).
tparc(t6,p8,a7).
tparc(t7,p7,a7).
tparc(t8,p3,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a11,0).
holds(p3,a7,0).
holds(p4,a3,0).
holds(p7,a9,0).
holdsbonds(p0,a10,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
