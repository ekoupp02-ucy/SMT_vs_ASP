%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a10).
ptarc(p2,t4,a5).
ptarc(p3,t2,a5).
ptarcb(p4,t3,a2,a5).
ptarc(p4,t6,a1).
ptarc(p5,t7,a5).
ptarc(p6,t5,a4).
ptarc(p7,t6,a0).
ptarc(p8,t0,a2).
ptarc(p8,t0,a5).
ptarcb(p8,t0,a0,a1).
ptarc(p9,t1,a4).
tparc(t0,p4,a2).
tparc(t0,p7,a5).
tparcb(t0,p7,a0,a1).
tparc(t1,p6,a4).
tparc(t2,p2,a5).
tparcb(t3,p1,a2,a5).
tparc(t4,p5,a5).
tparc(t5,p3,a4).
tparc(t6,p1,a0).
tparc(t6,p1,a1).
tparc(t7,p8,a5).
tparc(t8,p9,a10).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p6,a4,0).
holdsbonds(p4,a2,a5,0).
holdsbonds(p8,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
