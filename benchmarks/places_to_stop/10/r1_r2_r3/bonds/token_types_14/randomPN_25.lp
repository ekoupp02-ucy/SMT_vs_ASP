%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a1).
ptarc(p2,t6,a1).
ptarc(p3,t2,a1).
ptarc(p4,t1,a1).
ptarc(p5,t4,a6).
ptarc(p6,t5,a8).
ptarcb(p6,t5,a7,a8).
ptarc(p7,t0,a8).
ptarc(p8,t7,a6).
ptarc(p9,t3,a6).
tparc(t0,p6,a8).
tparc(t1,p3,a1).
tparc(t2,p2,a1).
tparc(t3,p5,a6).
tparc(t4,p8,a6).
tparc(t5,p1,a8).
tparcb(t5,p1,a7,a8).
tparc(t6,p7,a1).
tparc(t7,p4,a6).
tparc(t8,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a9,0).
holds(p5,a6,0).
holdsbonds(p6,a7,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
