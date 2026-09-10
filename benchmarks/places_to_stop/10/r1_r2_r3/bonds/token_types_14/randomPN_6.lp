%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a5).
ptarc(p2,t1,a5).
ptarc(p3,t2,a4).
ptarc(p4,t8,a5).
ptarc(p5,t7,a5).
ptarcb(p5,t7,a13,a5).
ptarc(p6,t4,a5).
ptarc(p7,t6,a5).
ptarc(p8,t0,a4).
ptarc(p9,t5,a8).
tparc(t0,p3,a4).
tparc(t1,p1,a5).
tparc(t2,p2,a4).
tparc(t3,p4,a5).
tparc(t4,p7,a5).
tparc(t5,p6,a8).
tparc(t6,p5,a5).
tparc(t7,p8,a5).
tparcb(t7,p8,a13,a5).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p3,a4,0).
holds(p9,a8,0).
holdsbonds(p5,a13,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
