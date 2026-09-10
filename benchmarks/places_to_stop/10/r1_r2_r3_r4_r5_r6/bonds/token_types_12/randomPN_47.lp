%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a10).
ptarc(p2,t0,a0).
ptarc(p2,t8,a9).
ptarc(p3,t2,a9).
ptarc(p4,t3,a7).
ptarc(p5,t4,a9).
ptarc(p6,t5,a4).
ptarc(p6,t7,a5).
ptarcb(p6,t7,a0,a7).
ptarc(p7,t1,a7).
ptarc(p8,t9,a9).
ptarc(p9,t10,a9).
tparc(t0,p8,a0).
tparc(t1,p4,a7).
tparc(t2,p2,a9).
tparc(t3,p3,a7).
tparc(t4,p9,a9).
tparc(t5,p5,a4).
tparc(t6,p7,a10).
tparc(t7,p5,a5).
tparcb(t7,p5,a0,a7).
tparc(t8,p8,a9).
tparc(t9,p6,a9).
tparc(t10,p1,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a9,0).
holds(p6,a4,0).
holds(p6,a5,0).
holdsbonds(p6,a0,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
