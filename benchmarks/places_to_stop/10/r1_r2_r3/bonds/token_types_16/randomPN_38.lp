%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a4).
ptarc(p2,t8,a4).
ptarc(p3,t2,a10).
ptarc(p4,t3,a12).
ptarc(p5,t5,a6).
ptarc(p6,t6,a6).
ptarc(p7,t0,a11).
ptarcb(p7,t0,a12,a6).
ptarc(p8,t7,a4).
ptarc(p9,t4,a6).
tparc(t0,p4,a11).
tparcb(t0,p4,a12,a6).
tparc(t1,p8,a4).
tparc(t2,p1,a10).
tparc(t3,p3,a12).
tparc(t4,p5,a6).
tparc(t5,p6,a6).
tparc(t6,p7,a6).
tparc(t7,p2,a4).
tparc(t8,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a10,0).
holds(p7,a11,0).
holdsbonds(p7,a12,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
