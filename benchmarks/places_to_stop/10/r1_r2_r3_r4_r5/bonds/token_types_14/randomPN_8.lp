%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a9).
ptarc(p0,t7,a7).
ptarcb(p0,t7,a12,a5).
ptarc(p2,t4,a9).
ptarc(p3,t3,a12).
ptarc(p4,t1,a12).
ptarc(p5,t0,a7).
ptarc(p6,t2,a9).
ptarc(p7,t6,a8).
ptarc(p8,t9,a7).
ptarc(p9,t8,a0).
tparc(t0,p8,a7).
tparc(t1,p3,a12).
tparc(t2,p2,a9).
tparc(t3,p1,a12).
tparc(t4,p4,a9).
tparc(t5,p5,a9).
tparc(t6,p6,a8).
tparc(t7,p7,a7).
tparcb(t7,p7,a12,a5).
tparc(t8,p1,a0).
tparc(t9,p9,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p7,a8,0).
holds(p9,a0,0).
holdsbonds(p0,a12,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
