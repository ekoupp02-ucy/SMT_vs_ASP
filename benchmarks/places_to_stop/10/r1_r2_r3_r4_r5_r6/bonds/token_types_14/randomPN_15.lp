%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t9,a9).
ptarc(p2,t1,a2).
ptarc(p3,t2,a10).
ptarcb(p3,t2,a11,a12).
ptarc(p3,t7,a2).
ptarc(p4,t3,a7).
ptarc(p5,t0,a7).
ptarc(p6,t4,a12).
ptarc(p6,t6,a2).
ptarc(p7,t8,a12).
ptarc(p8,t5,a2).
tparc(t0,p4,a7).
tparc(t1,p3,a2).
tparcb(t2,p1,a11,a12).
tparc(t2,p9,a10).
tparc(t3,p2,a7).
tparc(t4,p7,a12).
tparc(t5,p6,a2).
tparc(t6,p5,a2).
tparc(t7,p3,a2).
tparc(t8,p5,a12).
tparc(t9,p8,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a13,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a2,0).
holds(p3,a10,0).
holds(p4,a7,0).
holdsbonds(p3,a11,a12,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
