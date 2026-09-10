%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t0,a0,a9).
ptarc(p0,t1,a0).
ptarc(p0,t1,a6).
ptarc(p0,t1,a4).
ptarc(p0,t1,a9).
ptarc(p3,t4,a7).
ptarc(p4,t7,a10).
ptarc(p5,t3,a3).
ptarc(p6,t5,a7).
ptarc(p7,t6,a9).
ptarc(p8,t2,a9).
ptarc(p9,t8,a3).
tparcb(t0,p7,a0,a9).
tparc(t1,p6,a0).
tparcb(t1,p2,a4,a9).
tparc(t1,p1,a6).
tparc(t2,p1,a9).
tparc(t3,p9,a3).
tparc(t4,p6,a7).
tparc(t5,p3,a7).
tparc(t6,p5,a9).
tparc(t7,p8,a10).
tparc(t8,p4,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p3,a7,0).
holds(p4,a10,0).
holds(p5,a3,0).
holdsbonds(p0,a0,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
