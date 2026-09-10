%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a8).
ptarcb(p2,t1,a11,a6).
ptarc(p3,t0,a12).
ptarc(p4,t3,a8).
ptarc(p4,t5,a2).
ptarc(p5,t4,a8).
ptarc(p6,t6,a8).
ptarc(p7,t7,a12).
ptarc(p9,t8,a12).
tparc(t0,p7,a12).
tparcb(t1,p8,a11,a6).
tparc(t2,p4,a8).
tparc(t3,p5,a8).
tparc(t4,p6,a8).
tparc(t5,p4,a2).
tparc(t6,p3,a8).
tparc(t7,p9,a12).
tparc(t8,p2,a12).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a12,0).
holds(p4,a2,0).
holdsbonds(p2,a11,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
