%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a4).
ptarc(p2,t2,a5).
ptarc(p3,t1,a5).
ptarcb(p3,t1,a12,a3).
ptarc(p4,t3,a12).
ptarc(p5,t4,a0).
ptarc(p6,t0,a0).
ptarc(p7,t6,a4).
ptarc(p8,t7,a12).
ptarc(p9,t8,a4).
tparc(t0,p5,a0).
tparc(t1,p1,a5).
tparcb(t1,p1,a12,a3).
tparc(t2,p3,a5).
tparc(t3,p8,a12).
tparc(t4,p4,a0).
tparc(t5,p7,a4).
tparc(t6,p9,a4).
tparc(t7,p2,a12).
tparc(t8,p6,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a5,0).
holds(p5,a0,0).
holdsbonds(p3,a12,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
