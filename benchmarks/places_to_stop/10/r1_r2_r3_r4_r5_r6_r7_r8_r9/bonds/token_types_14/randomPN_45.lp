%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a10).
ptarc(p2,t1,a3).
ptarc(p2,t1,a8).
ptarc(p2,t1,a4).
ptarc(p3,t3,a4).
ptarc(p4,t4,a3).
ptarc(p6,t2,a7).
ptarc(p7,t5,a8).
ptarcb(p8,t0,a10,a8).
ptarc(p9,t3,a8).
tparcb(t0,p7,a10,a8).
tparc(t1,p3,a4).
tparcb(t1,p9,a3,a8).
tparc(t2,p2,a7).
tparc(t3,p5,a10).
tparcb(t3,p8,a4,a8).
tparc(t4,p6,a3).
tparc(t5,p4,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a3,0).
holds(p2,a4,0).
holds(p6,a7,0).
holdsbonds(p8,a10,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
