%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t2,a6).
ptarcb(p2,t2,a1,a11).
ptarc(p3,t0,a4).
ptarc(p4,t3,a0).
ptarc(p5,t4,a4).
ptarc(p6,t8,a4).
ptarc(p7,t6,a11).
ptarc(p8,t5,a8).
ptarc(p9,t7,a12).
tparc(t0,p6,a4).
tparc(t1,p4,a0).
tparc(t2,p7,a6).
tparcb(t2,p7,a1,a11).
tparc(t3,p2,a0).
tparc(t4,p1,a4).
tparc(t5,p5,a8).
tparc(t6,p3,a11).
tparc(t7,p8,a12).
tparc(t8,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a6,0).
holds(p3,a4,0).
holds(p8,a8,0).
holds(p9,a12,0).
holdsbonds(p2,a1,a11,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
