%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a0).
ptarc(p2,t3,a7).
ptarc(p3,t2,a7).
ptarc(p4,t1,a3).
ptarc(p5,t0,a7).
ptarc(p6,t5,a7).
ptarc(p7,t4,a5).
ptarc(p8,t7,a7).
ptarcb(p8,t7,a10,a11).
ptarc(p9,t6,a7).
tparc(t0,p3,a7).
tparc(t1,p1,a3).
tparc(t2,p2,a7).
tparc(t3,p6,a7).
tparc(t4,p5,a5).
tparc(t5,p4,a7).
tparc(t6,p8,a7).
tparc(t7,p7,a7).
tparcb(t7,p7,a10,a11).
tparc(t8,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a7,0).
holds(p4,a3,0).
holds(p7,a5,0).
holdsbonds(p8,a10,a11,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
