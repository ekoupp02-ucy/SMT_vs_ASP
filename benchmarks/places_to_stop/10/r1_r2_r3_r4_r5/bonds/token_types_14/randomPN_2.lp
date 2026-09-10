%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p0,t4,a2).
ptarc(p3,t2,a10).
ptarcb(p3,t2,a0,a6).
ptarc(p3,t6,a10).
ptarc(p5,t0,a7).
ptarc(p5,t0,a5).
ptarcb(p5,t0,a11,a3).
ptarc(p6,t5,a2).
ptarc(p7,t3,a11).
ptarc(p8,t7,a2).
ptarc(p9,t8,a5).
tparcb(t0,p2,a11,a3).
tparcb(t0,p2,a11,a7).
tparc(t0,p9,a5).
tparc(t1,p6,a1).
tparc(t2,p2,a10).
tparcb(t2,p4,a0,a6).
tparc(t3,p5,a11).
tparc(t4,p6,a2).
tparc(t5,p8,a2).
tparc(t6,p7,a10).
tparc(t7,p3,a2).
tparc(t8,p1,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a10,0).
holds(p5,a5,0).
holds(p5,a7,0).
holdsbonds(p3,a0,a6,0).
holdsbonds(p5,a11,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
