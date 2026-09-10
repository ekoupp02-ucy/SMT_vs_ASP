%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a0).
ptarcb(p0,t8,a0,a2).
ptarc(p2,t0,a2).
ptarc(p3,t6,a2).
ptarc(p4,t3,a9).
ptarc(p5,t4,a2).
ptarc(p6,t5,a9).
ptarc(p7,t2,a13).
ptarc(p8,t7,a9).
ptarc(p9,t1,a9).
tparc(t0,p5,a2).
tparc(t1,p4,a9).
tparc(t2,p1,a13).
tparc(t3,p6,a9).
tparc(t4,p3,a2).
tparc(t5,p8,a9).
tparc(t6,p7,a2).
tparc(t7,p2,a9).
tparc(t8,p9,a0).
tparcb(t8,p9,a0,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p4,a9,0).
holds(p7,a13,0).
holdsbonds(p0,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
