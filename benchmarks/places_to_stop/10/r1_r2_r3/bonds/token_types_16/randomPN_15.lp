%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a15).
ptarc(p2,t8,a14).
ptarc(p3,t1,a8).
ptarc(p4,t3,a14).
ptarc(p5,t4,a7).
ptarcb(p5,t4,a10,a3).
ptarc(p6,t5,a8).
ptarc(p7,t6,a8).
ptarc(p8,t7,a14).
ptarc(p9,t0,a8).
tparc(t0,p6,a8).
tparc(t1,p7,a8).
tparc(t2,p3,a15).
tparc(t3,p8,a14).
tparc(t4,p1,a7).
tparcb(t4,p1,a10,a3).
tparc(t5,p5,a8).
tparc(t6,p4,a8).
tparc(t7,p2,a14).
tparc(t8,p9,a14).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a14,0).
holds(p3,a8,0).
holds(p5,a7,0).
holdsbonds(p5,a10,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
