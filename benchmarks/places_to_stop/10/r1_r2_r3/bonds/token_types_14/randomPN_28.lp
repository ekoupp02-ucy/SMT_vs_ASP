%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a7).
ptarc(p2,t0,a7).
ptarc(p3,t4,a1).
ptarc(p4,t5,a7).
ptarc(p5,t2,a2).
ptarcb(p5,t2,a3,a8).
ptarc(p6,t1,a5).
ptarc(p7,t6,a5).
ptarc(p8,t7,a1).
ptarc(p9,t8,a7).
tparc(t0,p9,a7).
tparc(t1,p7,a5).
tparc(t2,p1,a2).
tparcb(t2,p1,a3,a8).
tparc(t3,p4,a7).
tparc(t4,p8,a1).
tparc(t5,p6,a7).
tparc(t6,p2,a5).
tparc(t7,p5,a1).
tparc(t8,p3,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p3,a1,0).
holds(p5,a2,0).
holds(p6,a5,0).
holdsbonds(p5,a3,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
