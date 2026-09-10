%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a9).
ptarc(p2,t5,a1).
ptarc(p3,t2,a0).
ptarc(p4,t3,a1).
ptarc(p5,t4,a0).
ptarc(p6,t1,a2).
ptarc(p7,t7,a5).
ptarc(p8,t0,a0).
ptarc(p9,t8,a9).
ptarcb(p9,t8,a13,a7).
tparc(t0,p3,a0).
tparc(t1,p1,a2).
tparc(t2,p5,a0).
tparc(t3,p2,a1).
tparc(t4,p4,a0).
tparc(t5,p6,a1).
tparc(t6,p9,a9).
tparc(t7,p8,a5).
tparc(t8,p7,a9).
tparcb(t8,p7,a13,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a1,0).
holds(p3,a0,0).
holds(p6,a2,0).
holds(p7,a5,0).
holdsbonds(p9,a13,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
