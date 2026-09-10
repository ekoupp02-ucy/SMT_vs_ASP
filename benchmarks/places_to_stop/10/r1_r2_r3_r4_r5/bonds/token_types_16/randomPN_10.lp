%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a10).
ptarc(p2,t4,a0).
ptarc(p3,t1,a11).
ptarc(p4,t7,a10).
ptarc(p5,t8,a0).
ptarc(p6,t5,a9).
ptarcb(p6,t5,a11,a13).
ptarc(p7,t6,a11).
ptarc(p8,t2,a7).
ptarc(p9,t0,a13).
tparc(t0,p6,a13).
tparc(t1,p7,a11).
tparc(t2,p3,a7).
tparc(t3,p4,a10).
tparc(t4,p5,a0).
tparc(t5,p1,a9).
tparcb(t5,p1,a11,a13).
tparc(t6,p2,a11).
tparc(t7,p8,a10).
tparc(t8,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a0,0).
holds(p6,a9,0).
holds(p8,a7,0).
holdsbonds(p6,a11,a13,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
