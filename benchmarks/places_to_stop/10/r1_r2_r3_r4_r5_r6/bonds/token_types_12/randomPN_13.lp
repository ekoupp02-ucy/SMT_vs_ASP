%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p2,t1,a9).
ptarcb(p2,t1,a10,a8).
ptarc(p3,t2,a10).
ptarc(p5,t4,a10).
ptarc(p5,t4,a8).
ptarcb(p5,t4,a0,a9).
ptarc(p7,t5,a10).
ptarc(p8,t6,a10).
ptarcb(p9,t0,a10,a8).
tparcb(t0,p3,a10,a8).
tparc(t1,p1,a9).
tparcb(t1,p1,a10,a8).
tparc(t2,p2,a10).
tparc(t3,p5,a4).
tparc(t4,p4,a8).
tparc(t4,p9,a10).
tparcb(t4,p9,a0,a9).
tparc(t5,p8,a10).
tparc(t6,p6,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holdsbonds(p2,a10,a8,0).
holdsbonds(p5,a0,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
