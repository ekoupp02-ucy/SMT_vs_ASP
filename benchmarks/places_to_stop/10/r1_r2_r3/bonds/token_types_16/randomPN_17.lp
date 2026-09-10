%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a10).
ptarc(p2,t1,a15).
ptarc(p3,t3,a4).
ptarcb(p3,t3,a10,a6).
ptarc(p4,t0,a14).
ptarc(p5,t4,a3).
ptarc(p6,t5,a14).
ptarc(p7,t6,a14).
ptarc(p8,t7,a10).
ptarc(p9,t8,a3).
tparc(t0,p6,a14).
tparc(t1,p1,a15).
tparc(t2,p8,a10).
tparc(t3,p4,a4).
tparcb(t3,p4,a10,a6).
tparc(t4,p9,a3).
tparc(t5,p7,a14).
tparc(t6,p5,a14).
tparc(t7,p3,a10).
tparc(t8,p2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a15,0).
holds(p3,a4,0).
holds(p4,a14,0).
holds(p5,a3,0).
holdsbonds(p3,a10,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
