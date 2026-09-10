%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a7).
ptarc(p3,t0,a4).
ptarc(p3,t0,a7).
ptarcb(p3,t0,a10,a2).
ptarc(p4,t4,a2).
ptarc(p5,t3,a2).
ptarc(p6,t2,a8).
ptarc(p7,t5,a7).
ptarc(p8,t6,a8).
ptarc(p9,t7,a10).
tparc(t0,p5,a4).
tparcb(t0,p5,a10,a2).
tparc(t0,p9,a7).
tparc(t1,p7,a7).
tparc(t2,p8,a8).
tparc(t3,p4,a2).
tparc(t4,p6,a2).
tparc(t5,p3,a7).
tparc(t6,p1,a8).
tparc(t7,p2,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p3,a4,0).
holds(p6,a8,0).
holdsbonds(p3,a10,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
