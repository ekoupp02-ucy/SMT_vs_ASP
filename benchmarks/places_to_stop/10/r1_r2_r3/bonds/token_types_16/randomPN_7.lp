%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a14).
ptarc(p2,t3,a0).
ptarcb(p2,t3,a2,a8).
ptarc(p3,t1,a8).
ptarc(p4,t5,a7).
ptarc(p5,t4,a14).
ptarc(p6,t0,a9).
ptarc(p7,t7,a9).
ptarc(p8,t6,a9).
ptarc(p9,t8,a8).
tparc(t0,p7,a9).
tparc(t1,p2,a8).
tparc(t2,p5,a14).
tparc(t3,p9,a0).
tparcb(t3,p9,a2,a8).
tparc(t4,p3,a14).
tparc(t5,p6,a7).
tparc(t6,p1,a9).
tparc(t7,p8,a9).
tparc(t8,p4,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a0,0).
holds(p4,a7,0).
holds(p6,a9,0).
holdsbonds(p2,a2,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
