%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a12).
ptarc(p0,t8,a8).
ptarc(p2,t6,a8).
ptarcb(p2,t6,a12,a13).
ptarc(p3,t0,a12).
ptarc(p4,t4,a8).
ptarc(p5,t5,a12).
ptarc(p6,t9,a12).
ptarc(p7,t7,a12).
ptarc(p8,t2,a12).
ptarc(p9,t3,a8).
tparc(t0,p1,a12).
tparc(t1,p7,a12).
tparc(t2,p5,a12).
tparc(t3,p4,a8).
tparc(t4,p3,a8).
tparc(t5,p2,a12).
tparc(t6,p6,a8).
tparcb(t6,p6,a12,a13).
tparc(t7,p5,a12).
tparc(t8,p8,a8).
tparc(t9,p9,a12).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holdsbonds(p2,a12,a13,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
