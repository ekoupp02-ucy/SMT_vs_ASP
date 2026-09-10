%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a2).
ptarc(p2,t7,a8).
ptarc(p3,t1,a1).
ptarcb(p3,t1,a0,a6).
ptarc(p5,t2,a7).
ptarc(p6,t0,a8).
ptarc(p6,t5,a0).
ptarcb(p6,t5,a5,a8).
ptarc(p7,t6,a6).
ptarc(p8,t3,a4).
ptarc(p9,t8,a2).
tparc(t0,p2,a8).
tparc(t1,p4,a1).
tparcb(t1,p7,a0,a6).
tparc(t2,p3,a7).
tparc(t3,p5,a4).
tparc(t4,p9,a2).
tparcb(t5,p3,a5,a8).
tparcb(t5,p3,a0,a5).
tparc(t6,p1,a6).
tparc(t7,p8,a8).
tparc(t8,p6,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a12,0).
holds(p0,a13,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a9,0).
holds(p3,a1,0).
holds(p5,a7,0).
holds(p8,a4,0).
holdsbonds(p3,a0,a6,0).
holdsbonds(p6,a5,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
