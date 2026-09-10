%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a11).
ptarc(p2,t2,a9).
ptarc(p3,t6,a9).
ptarc(p4,t4,a11).
ptarc(p5,t7,a11).
ptarc(p6,t5,a15).
ptarc(p7,t0,a10).
ptarcb(p7,t0,a15,a2).
ptarc(p8,t1,a15).
ptarc(p9,t8,a15).
tparc(t0,p1,a10).
tparcb(t0,p1,a15,a2).
tparc(t1,p6,a15).
tparc(t2,p3,a9).
tparc(t3,p4,a11).
tparc(t4,p5,a11).
tparc(t5,p9,a15).
tparc(t6,p7,a9).
tparc(t7,p8,a11).
tparc(t8,p2,a15).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a9,0).
holds(p7,a10,0).
holdsbonds(p7,a15,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
