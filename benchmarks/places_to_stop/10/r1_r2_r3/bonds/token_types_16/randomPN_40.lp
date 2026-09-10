%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarc(p2,t0,a5).
ptarcb(p2,t0,a2,a7).
ptarc(p3,t5,a1).
ptarc(p4,t7,a5).
ptarc(p5,t4,a12).
ptarc(p6,t2,a15).
ptarc(p7,t6,a12).
ptarc(p8,t3,a12).
ptarc(p9,t8,a5).
tparc(t0,p4,a5).
tparcb(t0,p4,a2,a7).
tparc(t1,p3,a1).
tparc(t2,p2,a15).
tparc(t3,p5,a12).
tparc(t4,p7,a12).
tparc(t5,p6,a1).
tparc(t6,p1,a12).
tparc(t7,p9,a5).
tparc(t8,p8,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a5,0).
holds(p5,a12,0).
holds(p6,a15,0).
holdsbonds(p2,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
