%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t5,a0).
ptarc(p3,t7,a7).
ptarcb(p3,t7,a1,a10).
ptarc(p4,t4,a14).
ptarc(p5,t3,a10).
ptarc(p6,t0,a14).
ptarc(p7,t2,a0).
ptarc(p8,t6,a10).
ptarc(p9,t8,a2).
tparc(t0,p4,a14).
tparc(t1,p9,a2).
tparc(t2,p1,a0).
tparc(t3,p3,a10).
tparc(t4,p5,a14).
tparc(t5,p6,a0).
tparc(t6,p7,a10).
tparc(t7,p8,a7).
tparcb(t7,p8,a1,a10).
tparc(t8,p2,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a0,0).
holds(p3,a7,0).
holds(p4,a14,0).
holdsbonds(p3,a1,a10,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
