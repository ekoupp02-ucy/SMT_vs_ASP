%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a6).
ptarcb(p2,t0,a10,a9).
ptarc(p3,t7,a6).
ptarc(p4,t3,a10).
ptarc(p5,t4,a9).
ptarc(p7,t5,a10).
ptarc(p8,t6,a9).
ptarc(p9,t2,a9).
ptarc(p9,t2,a10).
tparcb(t0,p5,a10,a9).
tparc(t1,p3,a6).
tparc(t2,p2,a10).
tparc(t2,p6,a9).
tparc(t3,p7,a10).
tparc(t4,p8,a9).
tparc(t5,p1,a10).
tparc(t6,p4,a9).
tparc(t7,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holdsbonds(p2,a10,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
