%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a6).
ptarc(p3,t5,a6).
ptarc(p5,t3,a8).
ptarc(p6,t2,a3).
ptarc(p7,t4,a6).
ptarc(p8,t0,a8).
ptarc(p8,t0,a7).
ptarc(p8,t0,a4).
ptarc(p8,t0,a10).
ptarc(p8,t0,a2).
ptarcb(p8,t0,a1,a9).
tparc(t0,p1,a4).
tparc(t0,p4,a10).
tparc(t0,p5,a8).
tparc(t0,p5,a2).
tparc(t0,p9,a7).
tparcb(t0,p9,a1,a9).
tparc(t1,p7,a6).
tparc(t2,p2,a3).
tparc(t3,p6,a8).
tparc(t4,p3,a6).
tparc(t5,p8,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a11,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p5,a8,0).
holds(p6,a3,0).
holds(p8,a10,0).
holds(p8,a2,0).
holds(p8,a4,0).
holds(p8,a7,0).
holdsbonds(p8,a1,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
