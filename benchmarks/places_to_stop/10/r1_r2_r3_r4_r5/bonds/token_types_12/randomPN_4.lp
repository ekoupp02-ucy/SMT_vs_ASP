%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a7).
ptarc(p0,t2,a10).
ptarc(p0,t2,a0).
ptarc(p2,t0,a0).
ptarc(p2,t0,a3).
ptarcb(p2,t0,a11,a5).
ptarcb(p5,t7,a0,a9).
ptarc(p6,t3,a4).
ptarc(p7,t1,a4).
ptarc(p7,t5,a9).
ptarc(p8,t6,a10).
ptarc(p9,t4,a9).
tparc(t0,p1,a0).
tparcb(t0,p4,a11,a5).
tparcb(t0,p4,a3,a5).
tparc(t1,p6,a4).
tparc(t2,p3,a0).
tparc(t2,p8,a10).
tparc(t2,p8,a7).
tparc(t3,p2,a4).
tparc(t4,p7,a9).
tparc(t5,p6,a9).
tparc(t6,p5,a10).
tparcb(t7,p9,a0,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a3,0).
holds(p6,a4,0).
holdsbonds(p2,a11,a5,0).
holdsbonds(p5,a0,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
