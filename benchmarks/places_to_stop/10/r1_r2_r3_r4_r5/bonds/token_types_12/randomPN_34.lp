%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p2,t6,a11).
ptarcb(p2,t6,a10,a8).
ptarc(p2,t8,a5).
ptarc(p4,t2,a10).
ptarc(p5,t3,a5).
ptarc(p6,t5,a8).
ptarc(p6,t7,a11).
ptarc(p7,t4,a2).
ptarc(p8,t0,a9).
ptarc(p8,t0,a10).
ptarcb(p8,t0,a0,a1).
ptarc(p9,t9,a2).
tparc(t0,p4,a10).
tparcb(t0,p4,a0,a1).
tparc(t0,p6,a9).
tparc(t1,p5,a5).
tparc(t2,p3,a10).
tparc(t3,p2,a5).
tparc(t4,p9,a2).
tparc(t5,p1,a8).
tparcb(t6,p6,a10,a8).
tparcb(t6,p6,a11,a8).
tparc(t7,p7,a11).
tparc(t8,p8,a5).
tparc(t9,p1,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a11,0).
holds(p7,a2,0).
holds(p8,a9,0).
holdsbonds(p2,a10,a8,0).
holdsbonds(p8,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
