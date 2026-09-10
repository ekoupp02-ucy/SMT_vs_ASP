%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a11).
ptarc(p2,t3,a10).
ptarcb(p2,t3,a0,a9).
ptarc(p3,t4,a1).
ptarc(p4,t0,a6).
ptarc(p5,t2,a6).
ptarc(p6,t1,a10).
ptarc(p7,t6,a8).
ptarc(p8,t7,a6).
ptarc(p9,t8,a1).
tparc(t0,p8,a6).
tparc(t1,p2,a10).
tparc(t2,p1,a6).
tparc(t3,p4,a10).
tparcb(t3,p4,a0,a9).
tparc(t4,p9,a1).
tparc(t5,p6,a11).
tparc(t6,p3,a8).
tparc(t7,p7,a6).
tparc(t8,p5,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p2,a10,0).
holds(p3,a1,0).
holds(p4,a6,0).
holds(p7,a8,0).
holdsbonds(p2,a0,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
