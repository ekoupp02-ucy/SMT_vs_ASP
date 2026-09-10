%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a3).
ptarc(p2,t1,a10).
ptarc(p3,t1,a7).
ptarc(p5,t2,a8).
ptarc(p6,t0,a10).
ptarc(p6,t0,a8).
ptarc(p6,t0,a3).
ptarcb(p6,t0,a0,a4).
ptarc(p7,t1,a3).
ptarc(p8,t3,a6).
tparcb(t0,p5,a0,a4).
tparcb(t0,p5,a0,a8).
tparc(t0,p7,a3).
tparc(t0,p2,a10).
tparc(t1,p1,a10).
tparc(t1,p4,a7).
tparc(t1,p9,a3).
tparc(t2,p3,a8).
tparc(t3,p6,a6).
tparc(t4,p8,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a9,0).
holds(p2,a10,0).
holds(p3,a7,0).
holds(p5,a8,0).
holds(p8,a6,0).
holdsbonds(p6,a0,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
