%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a7).
ptarc(p2,t1,a10).
ptarcb(p2,t1,a12,a5).
ptarc(p3,t2,a13).
ptarc(p4,t4,a9).
ptarc(p5,t7,a9).
ptarc(p6,t5,a7).
ptarc(p7,t6,a9).
ptarc(p8,t0,a12).
ptarc(p9,t8,a12).
tparc(t0,p2,a12).
tparc(t1,p9,a10).
tparcb(t1,p9,a12,a5).
tparc(t2,p1,a13).
tparc(t3,p6,a7).
tparc(t4,p7,a9).
tparc(t5,p4,a7).
tparc(t6,p5,a9).
tparc(t7,p8,a9).
tparc(t8,p3,a12).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p2,a10,0).
holds(p3,a13,0).
holds(p4,a9,0).
holdsbonds(p2,a12,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
