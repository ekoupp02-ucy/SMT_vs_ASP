%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarcb(p0,t2,a3,a7).
ptarc(p2,t1,a8).
ptarc(p3,t5,a0).
ptarc(p4,t3,a3).
ptarc(p5,t4,a3).
ptarc(p6,t7,a0).
ptarc(p7,t8,a3).
ptarc(p8,t0,a3).
ptarc(p9,t6,a2).
tparc(t0,p5,a3).
tparc(t1,p1,a8).
tparc(t2,p4,a0).
tparcb(t2,p4,a3,a7).
tparc(t3,p7,a3).
tparc(t4,p2,a3).
tparc(t5,p6,a0).
tparc(t6,p3,a2).
tparc(t7,p8,a0).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a9,0).
holds(p2,a8,0).
holds(p9,a2,0).
holdsbonds(p0,a3,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
