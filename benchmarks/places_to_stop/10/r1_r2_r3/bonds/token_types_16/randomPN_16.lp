%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a10).
ptarc(p2,t7,a15).
ptarc(p3,t8,a2).
ptarc(p4,t1,a2).
ptarc(p5,t5,a0).
ptarcb(p5,t5,a0,a12).
ptarc(p6,t4,a15).
ptarc(p7,t6,a2).
ptarc(p8,t0,a2).
ptarc(p9,t2,a7).
tparc(t0,p3,a2).
tparc(t1,p7,a2).
tparc(t2,p1,a7).
tparc(t3,p4,a10).
tparc(t4,p2,a15).
tparc(t5,p6,a0).
tparcb(t5,p6,a0,a12).
tparc(t6,p5,a2).
tparc(t7,p8,a15).
tparc(t8,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a15,0).
holds(p3,a2,0).
holds(p9,a7,0).
holdsbonds(p5,a0,a12,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
