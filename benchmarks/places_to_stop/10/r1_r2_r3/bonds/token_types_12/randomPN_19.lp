%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a1).
ptarc(p2,t4,a6).
ptarc(p3,t0,a10).
ptarc(p4,t8,a6).
ptarc(p5,t2,a2).
ptarc(p6,t5,a2).
ptarc(p7,t6,a10).
ptarcb(p7,t6,a0,a4).
ptarc(p8,t1,a6).
ptarc(p9,t3,a6).
tparc(t0,p7,a10).
tparc(t1,p4,a6).
tparc(t2,p6,a2).
tparc(t3,p2,a6).
tparc(t4,p5,a6).
tparc(t5,p3,a2).
tparc(t6,p1,a10).
tparcb(t6,p1,a0,a4).
tparc(t7,p8,a1).
tparc(t8,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a6,0).
holds(p3,a10,0).
holds(p5,a2,0).
holdsbonds(p7,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
