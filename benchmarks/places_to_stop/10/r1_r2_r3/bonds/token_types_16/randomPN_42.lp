%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a15).
ptarc(p2,t3,a11).
ptarc(p3,t2,a11).
ptarc(p4,t4,a7).
ptarc(p5,t0,a5).
ptarc(p6,t1,a11).
ptarc(p7,t6,a11).
ptarc(p8,t8,a5).
ptarcb(p8,t8,a1,a2).
ptarc(p9,t7,a8).
tparc(t0,p8,a5).
tparc(t1,p3,a11).
tparc(t2,p2,a11).
tparc(t3,p7,a11).
tparc(t4,p5,a7).
tparc(t5,p6,a15).
tparc(t6,p4,a11).
tparc(t7,p1,a8).
tparc(t8,p9,a5).
tparcb(t8,p9,a1,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a11,0).
holds(p4,a7,0).
holds(p5,a5,0).
holds(p9,a8,0).
holdsbonds(p8,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
