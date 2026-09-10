%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p2,t6,a4).
ptarc(p3,t8,a9).
ptarc(p4,t1,a0).
ptarc(p5,t7,a0).
ptarc(p6,t5,a0).
ptarc(p7,t0,a9).
ptarc(p8,t4,a6).
ptarcb(p8,t4,a4,a5).
ptarc(p9,t2,a8).
tparc(t0,p3,a9).
tparc(t1,p6,a0).
tparc(t2,p1,a8).
tparc(t3,p4,a4).
tparc(t4,p2,a6).
tparcb(t4,p2,a4,a5).
tparc(t5,p5,a0).
tparc(t6,p7,a4).
tparc(t7,p8,a0).
tparc(t8,p9,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a7,0).
holds(p3,a9,0).
holds(p4,a0,0).
holds(p8,a6,0).
holds(p9,a8,0).
holdsbonds(p8,a4,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
