%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a6).
ptarc(p2,t0,a4).
ptarcb(p2,t0,a0,a6).
ptarc(p3,t5,a10).
ptarc(p4,t6,a1).
ptarc(p5,t4,a4).
ptarc(p6,t2,a4).
ptarc(p7,t3,a0).
ptarc(p8,t7,a6).
ptarc(p9,t1,a1).
tparc(t0,p8,a4).
tparcb(t0,p8,a0,a6).
tparc(t1,p4,a1).
tparc(t2,p5,a4).
tparc(t3,p2,a0).
tparc(t4,p1,a4).
tparc(t5,p6,a10).
tparc(t6,p7,a1).
tparc(t7,p3,a6).
tparc(t8,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a4,0).
holds(p3,a10,0).
holds(p4,a1,0).
holdsbonds(p2,a0,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
